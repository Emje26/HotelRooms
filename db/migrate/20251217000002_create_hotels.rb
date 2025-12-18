class CreateHotels < ActiveRecord::Migration[7.1]
  def change
    create_table :hotels, id: :uuid do |t|
      t.string :name, null: false
      t.text :description
      t.string :address, null: false
      t.string :city, null: false
      t.string :country, null: false, default: "France"
      t.string :postal_code
      t.decimal :latitude, precision: 10, scale: 8
      t.decimal :longitude, precision: 11, scale: 8
      t.integer :stars, default: 3
      t.string :slug, null: false
      t.string :phone
      t.string :email
      t.time :check_in_time, default: "14:00"
      t.time :check_out_time, default: "11:00"
      t.boolean :active, default: true

      t.timestamps
    end

    add_index :hotels, :slug, unique: true
    add_index :hotels, :city
    add_index :hotels, :country
    add_index :hotels, :stars
    add_index :hotels, :active
    add_index :hotels, [:latitude, :longitude]
  end
end
