class Forecast < ApplicationRecord
  validates :address, presence: true

  geocoded_by :address do |forecast, results|
    if location = results.first
      forecast.latitude = location.latitude
      forecast.longitude = location.longitude
      forecast.zip_code = location.postal_code
    end
  end
  after_validation :geocode

  def temperature
    current.main.temp_f
  end

  def feels_like
    current.main.feels_like_f
  end

  def high
    current.main.temp_max_f
  end

  def low
    current.main.temp_min_f
  end

  def cached?
    Rails.cache.exist?(zip_code)
  end

  def current
    @current ||= Rails.cache.fetch(zip_code, expires_in: 30.minutes) do
      weather.current_weather(lat: latitude, lon: longitude, units: :fahrenheit)
    end
  end

  private
  def weather
    @weather ||= OpenWeather::Client.new(
      api_key: Rails.application.credentials.open_weather_api_key
    )
  end
end
