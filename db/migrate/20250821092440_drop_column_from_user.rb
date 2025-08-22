class DropColumnFromUser < ActiveRecord::Migration[7.1]
  def change
    remove_column :users , :adminkey ,:string
  end
end
