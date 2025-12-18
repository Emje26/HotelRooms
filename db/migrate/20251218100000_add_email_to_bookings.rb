class AddEmailToBookings < ActiveRecord::Migration[7.2]
  def change
    add_column :bookings, :email, :string
  end
end
