class RemoveFieldFromReservation < ActiveRecord::Migration[7.1]
  def change
    remove_column :reservations , :travel_date , :date
  end
end
