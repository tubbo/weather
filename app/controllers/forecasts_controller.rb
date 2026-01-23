class ForecastsController < ApplicationController
  def new
    @forecast = Forecast.new
  end

  def create
    @forecast = Forecast.create(params[:forecast])

    respond_with @forecast
  end

  def show
    @forecast = Forecast.find(params[:id])
  end
end
