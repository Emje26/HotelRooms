class CreateAmenities < ActiveRecord::Migration[7.1]
  def change
    create_table :amenities, id: :uuid do |t|
      t.string :name, null: false
      t.string :icon
      t.string :category

      t.timestamps
    end

    add_index :amenities, :name, unique: true
    add_index :amenities, :category
  end
end
