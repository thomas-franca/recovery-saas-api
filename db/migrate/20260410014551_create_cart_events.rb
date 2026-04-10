class CreateCartEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :cart_events do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :cart, null: false, foreign_key: true
      t.string :event_id
      t.string :event_type
      t.datetime :occurred_at
      t.jsonb :payload

      t.timestamps
    end
    add_index :cart_events, :event_id
  end
end
