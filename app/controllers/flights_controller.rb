class FlightsController < ApplicationController
  def index
    @airports = Airport.all
    @flight_dates = Flight.distinct.pluck(:start).map { |d| d.to_date }.uniq

    @flights = Flight.all
    if params[:departure_code].present?
      @flights = @flights.where(departure_airport: Airport.find_by(code: params[:departure_code]))
    end
    if params[:arrival_code].present?
      @flights = @flights.where(arrival_airport: Airport.find_by(code: params[:arrival_code]))
    end
    if params[:date].present?
      flight_date = Date.strptime(params[:date], '%Y%m%d') rescue nil
      @flights = @flights.where('DATE(start) = ?', flight_date) if flight_date
    end

    @passengers = params[:num_tickets] || 1
  end
end
