class CreateInventoryLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :inventory_logs do |t|
      t.references :Product, null: false, foreign_key: true
      t.integer :quantity
      t.text :reason

      t.timestamps
    end
  end
end
