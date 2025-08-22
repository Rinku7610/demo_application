class AddUserIdColumnInBus < ActiveRecord::Migration[7.1]
  def change
     add_reference :buses , :user , foreign_key: true
  end
end
