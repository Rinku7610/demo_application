class BusSchedulesController < ApplicationController

  before_action :authorized_admin ,only:[:new]
  before_action :set_bus , only:[:new,:create]
  def new
   @bus_schedule = @bus.bus_schedules.new
  end

  def create
     @bus_schedule = @bus.bus_schedules.new(
      date: bus_schedule_params[:date],
      available_seats: @bus.total_seats
    )

    if @bus_schedule.save
      redirect_to bus_path(@bus), notice: "Schedule created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private 
  def bus_schedule_params
    params.require(:bus_schedule).permit(:date)
  end

  def set_bus
     @bus = Bus.find(params[:bus_id])
  end
 
end
