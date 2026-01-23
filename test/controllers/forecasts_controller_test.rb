require "test_helper"

class ForecastsControllerTest < ActionDispatch::IntegrationTest
  test "save forecast and redirect" do
    linc = forecasts(:linc)

    post forecasts_url, params: { forecast: { address: linc.address } }

    assert_response :redirect
  end
end
