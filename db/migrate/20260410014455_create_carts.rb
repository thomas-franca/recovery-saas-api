class CreateCarts < ActiveRecord::Migration[8.1]
  def change
    create_table :carts do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :external_id
      t.string :status
      t.datetime :abandoned_at
      t.datetime :recovered_at

      t.timestamps
    end
  end
end
