class ForecastsController < ApplicationController
  def new
    @forecast = Forecast.new
  end

  def create
    @forecast = Forecast.create(forecast_params)

    redirect_to @forecast
  end

  def show
    @forecast = Forecast.find(params[:id])
  end

  private
  def forecast_params
    params[:forecast].permit(:address)
  end
end
