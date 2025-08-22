Rails.application.routes.draw do
 resources :users
 
  root "buses#index"
  
 resources :buses do 

 collection do
    get "my_buses"
 end
  member do
    get "select_date"
    post "available_seats"
      get "passengers_date"      # form to enter date
    post "show_passengers"     # handles form submission and shows passengers
end
   
  resources :bus_schedules do
     resources :reservations do
     member do
       get "cancel_form"      # form to input how many seats to cancel
        patch "cancel_seats"   # handle the logic for cancel or update
     end
    end
  end
 end



 resource :session , only:[:new , :create , :destroy]
end




