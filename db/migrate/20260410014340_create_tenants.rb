class CreateTenants < ActiveRecord::Migration[8.1]
  def change
    create_table :tenants do |t|
      t.string :name
      t.string :api_key

      t.timestamps
    end
    add_index :tenants, :api_key
  end
end
