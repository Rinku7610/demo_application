class AddColumnInUser < ActiveRecord::Migration[7.1]
  def change
     add_column :users , :adminkey , :string
  end
end
