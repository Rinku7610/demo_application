class BusesController < ApplicationController

before_action :require_signin, except:[:index]
before_action :require_admin , only:[:new]
before_action :authorized_admin , only:[:passengers_date]
before_action :set_bus , except:[:index , :new , :create , :my_buses]
before_action :get_date , only:[:available_seats, :show_passengers]

def select_date
  
end

def available_seats
   if InvalidDate.invalid?(@journey_date)
    alert
    redirect_to select_date_bus_path(@bus)
   else 
      @bus_schedule = BusSchedule.find_by(bus_id: @bus.id, date: @date)
      if @bus_schedule.nil?
        schedule_alert
        redirect_to select_date_bus_path(@bus)
      elsif @bus_schedule.available_seats==0
        flash[:alert] = "Oops !! All seats are full in this bus for this date"
        redirect_to select_date_bus_path(@bus)
      else
        redirect_to new_bus_bus_schedule_reservation_path(@bus, @bus_schedule)
      end
   end   
end
  def passengers_date
    
  end

  def show_passengers
    if InvalidDate.invalid?(@journey_date)
      alert
      redirect_to passengers_date_bus_path(@bus)
    else 
      @bus_schedule = BusSchedule.find_by(bus_id: @bus.id, date: @date)
      if @bus_schedule.nil?
        schedule_alert
        redirect_to passengers_date_bus_path(@bus)
      else
        redirect_to bus_bus_schedule_reservations_path(@bus, @bus_schedule)
      end
    end
  end

  #Show all created buses and also search the particular bus with using bus name and route of bus
  def index
    @buses = GetBuses.filter(params)
  end 

  def show
  
  end

  def new
   @bus = Bus.new
  end


 # If sign in user is admin (bus owner) so created the bus ,sets user_id automatically
 def create
  if current_user.admin?
    @bus = current_user.owned_buses.build(bus_params) 
    if @bus.save
      redirect_to @bus, notice: "Thanks for registering the bus"
    else
      render :new, status: :unprocessable_entity
    end
  end
 end

 #Sign in user is an admin (bus owner) see their own created bus 
 def my_buses
  if current_user.admin?
    @buses = current_user.owned_buses
  else
    redirect_to root_path, alert: "Access denied: Only admins can view their buses"
  end
 end


 private 
#  #Bus parameters
 def bus_params
   params.require(:bus).permit(:name, :registration_num, :source, :destination, :total_seats)
 end


 def authorized_admin
   @bus = Bus.find(params[:id])
   if @bus.user.id != current_user.id
     redirect_to buses_url , alert:"Unauthorized access!!"
   end
 end
#Find the bus with using bus id this method is common for more than one action of controllers so it added in private
def set_bus
  @bus = Bus.find(params[:id])
end
 
def get_date
  @journey_date = params[:journey_date]
  @date=Date.parse(@journey_date)
end

def alert
   flash[:alert] = "Please select a valid future journey date"
end

def schedule_alert
  flash[:alert] = "No schedule found for this date"
end

end
