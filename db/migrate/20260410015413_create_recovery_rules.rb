class CreateRecoveryRules < ActiveRecord::Migration[8.1]
  def change
    create_table :recovery_rules do |t|
      t.references :tenant, null: false, foreign_key: true
      t.integer :abandoned_after_minutes

      t.timestamps
    end
  end
end
