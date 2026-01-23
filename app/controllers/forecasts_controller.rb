class ForecastsController < ApplicationController
  def new
    @forecast = Forecast.new
  end

  def create
    @forecast = Forecast.create(forecast_params)

    respond_with @forecast
  end

  def show
    @forecast = Forecast.find(params[:id])
  end

  private
  def forecast_params
    params[:forecast].permit(:address)
  end
end
