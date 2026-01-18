class CreateServices < ActiveRecord::Migration[8.0]
  def change
    create_table :services do |t|
      t.string :title, null: false
      t.string :icon, null: false
      t.text :description, null: false
      t.integer :order, null: false

      t.timestamps
    end

    add_index :services, :order
  end
end