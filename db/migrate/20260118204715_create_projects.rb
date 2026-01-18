class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :title, null: false
      t.string :category, null: false
      t.text :description
      t.string :image_url, null: false
      t.boolean :featured, default: false

      t.timestamps
    end

    add_index :projects, :category
    add_index :projects, :featured
  end
end