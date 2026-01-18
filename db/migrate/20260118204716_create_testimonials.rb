class CreateTestimonials < ActiveRecord::Migration[8.0]
  def change
    create_table :testimonials do |t|
      t.string :name, null: false
      t.string :location, null: false
      t.integer :rating, null: false
      t.text :content, null: false

      t.timestamps
    end

    add_index :testimonials, :rating
  end
end