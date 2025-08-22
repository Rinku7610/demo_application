class ApplicationController < ActionController::Base

  private 
  def current_user
    if session[:user_id]
      User.find(session[:user_id])
    end
  end

  helper_method :current_user


  def current_user?(user)
    current_user==user
  end

  helper_method :current_user?

  
  def require_signin
   unless current_user
    session[:intended_url]=request.url
    redirect_to new_session_url , alert:"Please sign in first!!"
   end
  end

  def require_admin
   unless current_user.admin?
     redirect_to buses_url , alert:"Unauthorized access!!"
   end
  end

  def require_correct_user
    @user=User.find(params[:id])
       unless current_user?(@user)
        redirect_to buses_url , alert:"Unauthorized access!!"
       end
  end

 def authorized_admin
   @bus = Bus.find(params[:bus_id])
   if @bus.user.id != current_user.id
      redirect_to buses_url , alert:"Unauthorized access!!"
   end
 end

end

