class CreateBookings < ActiveRecord::Migration[7.1]
  def change
    create_table :bookings, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :room, null: false, foreign_key: true, type: :uuid
      t.date :check_in, null: false
      t.date :check_out, null: false
      t.integer :guests_count, default: 1, null: false
      t.decimal :total_price, precision: 10, scale: 2, null: false
      t.integer :status, default: 0, null: false
      t.text :special_requests
      t.string :confirmation_number, null: false
      t.datetime :cancelled_at

      t.timestamps
    end

    add_index :bookings, :check_in
    add_index :bookings, :check_out
    add_index :bookings, :status
    add_index :bookings, :confirmation_number, unique: true
    add_index :bookings, [:room_id, :check_in, :check_out]
  end
end
