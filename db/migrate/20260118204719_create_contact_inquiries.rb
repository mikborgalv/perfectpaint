class CreateContactInquiries < ActiveRecord::Migration[8.0]
  def change
    create_table :contact_inquiries do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.text :message, null: false
      t.string :service_type

      t.timestamps
    end

    add_index :contact_inquiries, :email
    add_index :contact_inquiries, :created_at
  end
end