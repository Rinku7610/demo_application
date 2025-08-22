class ReservationsController < ApplicationController

  before_action :require_admin ,only:[:index]
  before_action :authorized_admin , only:[:index]
  before_action :set_buses 

def index
   @reservations = @bus_schedule.reservations
end


def new
  @reservation = Reservation.new
  #it preloads all associated seats
  @seats = @bus_schedule.seats.includes(:reservation) #params[:seat_ids] params[63,64] it is seat_id
end

  def create
  seat_ids = params[:seat_ids] || []
  selected_seats = @bus_schedule.seats.where(id: seat_ids, reservation_id: nil)

  if selected_seats.count != seat_ids.count
    seat_alert
    @reservation = Reservation.new
    @seats = @bus_schedule.seats.includes(:reservation)
    render :new, status: :unprocessable_entity and return
  end

  @reservation = current_user.reservations.build(
    bus_schedule: @bus_schedule,
    how_many_seats: selected_seats.count
  )

  if @reservation.save
    @bus_schedule.decrement!(:available_seats, selected_seats.count)
    selected_seats.update_all(reservation_id: @reservation.id)
    redirect_to root_path, notice: "Seats booked!"
  else
    flash.now[:alert] = "Please select the seat properly"
    @seats = @bus_schedule.seats.includes(:reservation)
    render :new, status: :unprocessable_entity
  end
  end


  def cancel_form
    @reservation = current_user.reservations.find_by!(id: params[:id], bus_schedule_id: @bus_schedule.id)
    @seats = @reservation.seats.order(:seat_number) 
  end

  def cancel_seats
    @reservation = current_user.reservations.find_by!(id: params[:id], bus_schedule_id: @bus_schedule.id)
    seat_ids = params[:seat_ids]
     if seat_ids.blank?
      redirect_to cancel_seats_bus_bus_schedule_reservation_path(@bus, @bus_schedule, @reservation), alert: "No seats selected."
      return
     end

  # Free the selected seats (only if they belong to this reservation)
  cancelled_count = Seat.where(id: seat_ids, reservation_id: @reservation.id).update_all(reservation_id: nil)

  # Update how many seats remain in this reservation
   if cancelled_count==@reservation.how_many_seats
    @reservation.destroy
    @bus_schedule.increment!(:available_seats, cancelled_count)
    redirect_to current_user, notice: "All seats are cancelled successfully"
   else
     @reservation.update(how_many_seats: @reservation.seats.count)
   @bus_schedule.increment!(:available_seats, cancelled_count)
   redirect_to current_user, notice: "Seats cancelled successfully."
 
   end
  end


  private
  
   def set_buses 
    @bus = Bus.find(params[:bus_id])
   @bus_schedule = BusSchedule.find(params[:bus_schedule_id])
   end

   def seat_alert
     flash[:alert] = "Some selected seats were already booked!!"
   end

end
