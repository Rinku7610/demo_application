class CreateReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :reservations do |t|
      t.date :travel_date
      t.integer :how_many_seats
      t.references :user, null: false, foreign_key: true
      t.references :bus_schedule, null: false, foreign_key: true

      t.timestamps
    end
  end
end
