class AddFieldsInBuses < ActiveRecord::Migration[7.1]
  def change
    add_column :buses ,:registration_num , :integer
    add_column :buses , :source , :string
     add_column :buses , :destination , :string
    add_column :buses , :total_seats , :integer
    
  end
end
