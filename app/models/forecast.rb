class Forecast < ApplicationRecord
  validates :address, presence: true

  private
  def weather
    @weather ||= OpenWeather::Client.new(
      api_key: Rails.application.credentials.open_weather_api_key
    )
  end
end
