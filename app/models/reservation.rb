class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :bus_schedule
  has_many :seats ,dependent: :destroy
  
  validates :how_many_seats , presence:true , numericality: { only_integer: true , greater_than: 0}
 
  
end
