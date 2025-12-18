class CreateRooms < ActiveRecord::Migration[7.1]
  def change
    create_table :rooms, id: :uuid do |t|
      t.references :hotel, null: false, foreign_key: true, type: :uuid
      t.string :name, null: false
      t.integer :room_type, default: 0, null: false
      t.integer :capacity, default: 2, null: false
      t.decimal :price_per_night, precision: 10, scale: 2, null: false
      t.text :description
      t.integer :floor
      t.string :room_number
      t.integer :size_sqm
      t.boolean :active, default: true

      t.timestamps
    end

    add_index :rooms, :room_type
    add_index :rooms, :capacity
    add_index :rooms, :price_per_night
    add_index :rooms, :active
    add_index :rooms, [:hotel_id, :room_number], unique: true
  end
end
