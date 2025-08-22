class CreateBusSchedules < ActiveRecord::Migration[7.1]
  def change
    create_table :bus_schedules do |t|
      t.integer :available_seats
      t.date :date
      t.references :bus, null: false, foreign_key: true

      t.timestamps
    end
  end
end


