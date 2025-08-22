class BusSchedule < ApplicationRecord
  belongs_to :bus
  has_many :reservations , dependent: :destroy
  has_many :seats , dependent: :destroy


  validate :valid_date
  validates :date , presence:true 
  validates :available_seats , presence:true , numericality: { only_integer: true , greater_than_or_equal_to: 0}
     validates :date, uniqueness: { scope: :bus_id, message: "schedule already exists for this bus on this date" }
  
  def valid_date
    if date<Date.today
     errors.add(:date , "must be greater than today's date")
    end
  end


  
after_create :generate_seats

private

def generate_seats
(1..bus.total_seats).each do |i|
seats.create(seat_number: i)
end
end



end
