class CreateReviews < ActiveRecord::Migration[7.1]
  def change
    create_table :reviews, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :hotel, null: false, foreign_key: true, type: :uuid
      t.integer :rating, null: false
      t.string :title
      t.text :content

      t.timestamps
    end

    add_index :reviews, :rating
    add_index :reviews, [:user_id, :hotel_id], unique: true
  end
end
