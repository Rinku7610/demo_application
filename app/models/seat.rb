class Seat < ApplicationRecord
  belongs_to :bus_schedule
  belongs_to :reservation ,optional: true

end
