class AddAvailabilityPeriodsToRooms < ActiveRecord::Migration[7.1]
  def change
    add_column :rooms, :available_from_day, :integer, default: 1, comment: "Jour du mois à partir duquel la chambre est disponible"
    add_column :rooms, :available_to_day, :integer, default: 31, comment: "Jour du mois jusqu'auquel la chambre est disponible"

    add_index :rooms, [:available_from_day, :available_to_day]
  end
end
