# Represents a forecast requested by a user, containing their saved address
# details and the geocoded location/ZIP code.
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

  # The current reported temperature in Fahrenheit.
  def temperature
    current.main.temp_f
  end

  # The "feels like" temperature in Fahrenheit.
  def feels_like
    current.main.feels_like_f
  end

  # The posted high temperature in Fahrenheit.
  def high
    current.main.temp_max_f
  end

  # The posted low temperature in Fahrenheit.
  def low
    current.main.temp_min_f
  end

  # Whether a cache entry exists for this ZIP code.
  def cached?
    Rails.cache.exist?(zip_code)
  end

  # The current weather information, cached by ZIP code for 30 minutes.
  def current
    @current ||= Rails.cache.fetch(zip_code, expires_in: 30.minutes) do
      weather.current_weather(lat: latitude, lon: longitude, units: :fahrenheit)
    end
  end

  private

  # The OpenWeather client instance.
  #
  # @private
  def weather
    @weather ||= OpenWeather::Client.new(
      api_key: Rails.application.credentials.open_weather_api_key
    )
  end
end
