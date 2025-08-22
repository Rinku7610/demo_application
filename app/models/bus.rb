class Bus < ApplicationRecord
   
   has_many :bus_schedules , dependent: :destroy
   belongs_to :user
   
  validates :name , presence:true 
  validates :registration_num , presence:true , uniqueness:true
  validates :source , presence:true
   validates :destination , presence:true
  validates :total_seats , presence:true,numericality: { only_integer: true , greater_than: 0}

  


end
