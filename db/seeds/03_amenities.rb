# Amenities seeds
puts "Creating amenities..."

amenities_data = [
  { name: "WiFi", icon: "wifi", category: "connectivity" },
  { name: "Parking", icon: "car", category: "services" },
  { name: "Piscine", icon: "swimming-pool", category: "leisure" },
  { name: "Salle de sport", icon: "dumbbell", category: "leisure" },
  { name: "Spa", icon: "spa", category: "wellness" },
  { name: "Restaurant", icon: "utensils", category: "food" },
  { name: "Bar", icon: "glass-martini", category: "food" },
  { name: "Room Service", icon: "concierge-bell", category: "services" },
  { name: "Climatisation", icon: "snowflake", category: "comfort" },
  { name: "TV", icon: "tv", category: "entertainment" },
  { name: "Coffre-fort", icon: "lock", category: "security" },
  { name: "Mini-bar", icon: "wine-bottle", category: "food" },
  { name: "Balcon", icon: "door-open", category: "comfort" },
  { name: "Vue mer", icon: "water", category: "view" },
  { name: "Vue montagne", icon: "mountain", category: "view" },
  { name: "Accessibilité Handicapés", icon: "wheelchair", category: "accessibility" }
]

amenities_data.each do |amenity_data|
  Amenity.find_or_create_by!(name: amenity_data[:name]) do |amenity|
    amenity.assign_attributes(amenity_data)
  end
end

puts "✅ #{Amenity.count} amenities created"
