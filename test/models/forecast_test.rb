require "test_helper"

class ForecastTest < ActiveSupport::TestCase
  test "geocode address" do
    VCR.use_cassette :geocode_address do
      linc = forecasts(:linc)
      forecast = Forecast.create(address: linc.address)

      assert_equal 39.900859, forecast.latitude
      assert_equal -75.167204, forecast.longitude
      assert_equal 19147, forecast.zip_code
    end
  end

  test "lookup weather" do
    VCR.use_cassette :lookup_weather do
      forecast = forecasts(:linc)

      assert_equal 37.47, forecast.temperature 
      assert_equal 29.41, forecast.feels_like
      assert_equal 39.16, forecast.high
      assert_equal 35.22, forecast.low
    end
  end
end
