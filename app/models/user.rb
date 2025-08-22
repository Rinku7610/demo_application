class User < ApplicationRecord
  has_many :reservations , dependent: :destroy
  
  has_many :bus_schedules, through: :reservations
  
  has_many :buses, through: :bus_schedules

  has_many :owned_buses, -> { where.not(user_id: nil) }, class_name: "Bus", foreign_key: "user_id"

  has_secure_password

  validates :name , presence:true 
  validates :email , presence:true ,
   format: {with: /\S+@\S+/ } , uniqueness: {case_sensitive: false}

   validates :contact , presence:true , length:{is: 10} ,  uniqueness:true ,numericality: { only_integer: true , greater_than: 0}
   validates :password , presence:true


    validates :admin , inclusion: { in: [true, false], message: "must be true or false" }

   
end
