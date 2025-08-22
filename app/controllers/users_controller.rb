class UsersController < ApplicationController

    before_action :require_signin , except: [:new ,:create]
    before_action :require_admin , only:[:index]
     before_action :require_correct_user , only:[:show]

  def index
    @user = User.all
  end

  def show
    @user = User.find(params[:id])
    @reservations = @user.reservations
  end

  def new
    @user = User.new
  end

  def create
    @user=User.new(user_params)
     if @user.save
     redirect_to root_path , notice: "Thanks for creating the event"  
     else
      render :new , status: 422 
     end
  end

  private
  def user_params 
    params.require(:user).permit(:name, :email, :password,:contact,:admin)
  end 
end
