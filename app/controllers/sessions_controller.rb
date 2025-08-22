class SessionsController < ApplicationController

  def new
    
  end

  def create
     user=User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
        session[:user_id] = user.id
        redirect_to user , notice: "Welcome back, #{user.name}"
    else
       flash.now[:invalid]=true
      render "new" , status: 422
    end
  end

  def destroy
    session[:user_id]=nil
   flash[:notice]="You are now signed out"
    redirect_to buses_url , status: :see_other 
  end
end
