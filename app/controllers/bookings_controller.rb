class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id]) if params[:flight_id].present?
    @num_passengers = params[:num_tickets].to_i.clamp(1, 4)

    unless @flight
      redirect_to flights_path, alert: "Please select a flight."
      return
    end

    @booking = Booking.new(flight: @flight, num_passengers: @num_passengers)
    @num_passengers.times { @booking.passengers.build }
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to @booking, notice: "Booking successfully created!"
    else
      @flight = @booking.flight
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find(params[:id])
  end

  private

  def booking_params
    params.require(:booking).permit(:flight_id, :num_passengers, passengers_attributes: [:id, :name, :email])
  end
end
