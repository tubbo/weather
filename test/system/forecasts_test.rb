require "application_system_test_case"

class ForecastsTest < ApplicationSystemTestCase
  setup do
    @address = "One Lincoln Financial Field Way, Philadelphia, PA 19147"
  end

  test "find forecast for address" do
    VCR.use_cassette :find_forecast_for_address do
      visit root_url

      assert_selector "h1", text: "Get The Weather"

      fill_in "Address:", with: @address 
      click_on "Check Forecast"

      assert_selector "h1", text: "Forecast for 19147"
      assert_selector "p", text: @address
      assert_selector "h2", text: "37.02°"
    end
  end

  test "feels like and temperature range on forecast page" do
    VCR.use_cassette :feels_like_and_temperature_range do
      forecast = Forecast.create(address: @address)

      visit forecast_url(forecast)

      assert_selector "h1", text: "Forecast for 19147"
      assert_selector "p", text: @address
      assert_text "Feels Like: #{forecast.feels_like}°"
      assert_text "High:\n#{forecast.high}°"
      assert_text "Low:\n#{forecast.low}°"
    end
  end
end
