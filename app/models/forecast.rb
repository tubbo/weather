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

  def current
    Rails.cache.fetch zip_code, expires_in: 30.minutes do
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
