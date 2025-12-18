class CreateRoomAmenities < ActiveRecord::Migration[7.1]
  def change
    create_table :room_amenities, id: :uuid do |t|
      t.references :room, null: false, foreign_key: true, type: :uuid
      t.references :amenity, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end

    add_index :room_amenities, [:room_id, :amenity_id], unique: true
  end
end
