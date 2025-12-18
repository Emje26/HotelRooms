# Rooms seeds
puts "Creating rooms..."

# Récupérer l'aménagement accessibilité
accessibility_amenity = Amenity.find_by(name: "Accessibilité Handicapés")

# Récupérer tous les hôtels et les grouper par ville
hotels_by_city = Hotel.all.group_by(&:city)

# Noms de chambres uniques par hôtel
room_names_by_hotel = {
  # Paris
  "Hôtel du Sentier" => ["Studio Cosy", "Chambre Twin", "Suite Familiale"],
  "Le Petit Belleville" => ["Room Street Art", "Chambre Vintage", "Grande Suite"],
  "Auberge République" => ["Chambre Simple", "Chambre Confort", "Suite République"],
  # New York
  "Harlem Stay" => ["Jazz Room", "Soul Suite", "Family Groove"],
  "Queens Comfort Inn" => ["Cozy Corner", "Greek Escape", "Family Comfort"],
  "Brooklyn Backpacker" => ["Urban Pod", "Brooklyn Loft", "Artist Suite"],
  # Tokyo
  "Capsule Inn Shinjuku" => ["Capsule Deluxe", "Capsule Premium", "Suite Kabuki"],
  "Ueno Budget Hotel" => ["Ueno Room", "Museum View", "Garden Suite"],
  "Ikebukuro Traveler" => ["Anime Room", "Manga Suite", "Traveler Plus"]
}

Hotel.find_each.with_index do |hotel, hotel_index|
  # Déterminer le nombre d'hôtels dans cette ville
  hotels_in_city = hotels_by_city[hotel.city]
  city_index = hotels_in_city.index(hotel)

  # Vérifier si c'est le 1er hôtel de la ville (index 0) pour l'accessibilité
  has_accessibility = city_index == 0

  # Récupérer les noms de chambres pour cet hôtel
  hotel_room_names = room_names_by_hotel[hotel.name] || ["Chambre Simple", "Chambre Double", "Suite Familiale"]

  # Prix bas pour des hôtels économiques (25€ à 55€)
  room_configs = [
    { name: hotel_room_names[0], type: :single, capacity: 1, base_price: 25, from_day: 1, to_day: 10 },
    { name: hotel_room_names[1], type: :double, capacity: 3, base_price: 38, from_day: 10, to_day: 20 },
    { name: hotel_room_names[2], type: :family, capacity: 5, base_price: 55, from_day: 20, to_day: 31 }
  ]

  room_configs.each_with_index do |config, index|
    room = Room.find_or_create_by!(hotel: hotel, room_number: "#{index + 1}01") do |r|
      r.name = config[:name]
      r.room_type = config[:type]
      r.capacity = config[:capacity]
      r.price_per_night = config[:base_price]
      r.description = "#{config[:name]} - Chambre confortable et économique."
      r.floor = 1
      r.size_sqm = rand(12..25)
      r.active = true
      r.available_from_day = config[:from_day]
      r.available_to_day = config[:to_day]
    end

    # Ajouter l'accessibilité si c'est le premier hôtel de la ville
    if has_accessibility && accessibility_amenity
      RoomAmenity.find_or_create_by!(room: room, amenity: accessibility_amenity)
    end

    # Ajouter quelques aménités standard à chaque chambre
    standard_amenities = Amenity.where(category: ["connectivity", "comfort", "entertainment"]).to_a
    standard_amenities.sample(2).each do |amenity|
      RoomAmenity.find_or_create_by!(room: room, amenity: amenity)
    end
  end
end

puts "✅ #{Room.count} rooms created"
puts "✅ #{RoomAmenity.count} room amenities assigned"
