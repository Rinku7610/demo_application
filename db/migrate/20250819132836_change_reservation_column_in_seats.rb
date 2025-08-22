class ChangeReservationColumnInSeats < ActiveRecord::Migration[7.1]
  def change

    change_column_null :seats, :reservation_id, true
  end
end
