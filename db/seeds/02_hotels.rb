# Hotels seeds
puts "Creating hotels..."

hotels_data = [
  # Paris Hotels - Quartiers touristiques abordables
  {
    name: "Hôtel du Sentier",
    description: "Petit hôtel chaleureux au cœur du quartier Sentier, idéal pour découvrir Paris à petit prix. Proche du métro et des commerces.",
    address: "15 Rue d'Aboukir",
    city: "Paris",
    country: "France",
    postal_code: "75002",
    stars: 2,
    latitude: 48.8683,
    longitude: 2.3469,
    phone: "+33142334455",
    email: "contact@hoteldussentier.com"
  },
  {
    name: "Le Petit Belleville",
    description: "Hôtel convivial dans le quartier animé de Belleville. Ambiance multiculturelle, street art et petits restos pas chers à deux pas.",
    address: "42 Rue de Belleville",
    city: "Paris",
    country: "France",
    postal_code: "75020",
    stars: 2,
    latitude: 48.8720,
    longitude: 2.3840,
    phone: "+33143587612",
    email: "contact@petitbelleville.com"
  },
  {
    name: "Auberge République",
    description: "Hébergement simple et propre près de la Place de la République. Parfait pour les voyageurs qui veulent explorer Paris sans se ruiner.",
    address: "8 Rue du Faubourg du Temple",
    city: "Paris",
    country: "France",
    postal_code: "75011",
    stars: 2,
    latitude: 48.8679,
    longitude: 2.3634,
    phone: "+33148067890",
    email: "contact@aubergerepublique.com"
  },
  # New York Hotels - Quartiers abordables mais bien situés
  {
    name: "Harlem Stay",
    description: "Hôtel authentique au cœur de Harlem. Découvrez le vrai New York, sa culture jazz et soul, loin des prix de Manhattan.",
    address: "234 West 125th Street",
    city: "New York",
    country: "United States",
    postal_code: "10027",
    stars: 2,
    latitude: 40.8089,
    longitude: -73.9482,
    phone: "+12125551234",
    email: "contact@harlemstay.com"
  },
  {
    name: "Queens Comfort Inn",
    description: "Hôtel familial à Astoria, Queens. À 15 min de Manhattan en métro, avec les meilleurs restos grecs et des prix imbattables.",
    address: "31-02 Broadway",
    city: "New York",
    country: "United States",
    postal_code: "11106",
    stars: 2,
    latitude: 40.7614,
    longitude: -73.9243,
    phone: "+17185552345",
    email: "contact@queenscomfort.com"
  },
  {
    name: "Brooklyn Backpacker",
    description: "Auberge moderne à Bushwick, Brooklyn. Quartier street art, bars branchés et accès facile à Manhattan. Le bon plan des routards.",
    address: "156 Knickerbocker Avenue",
    city: "New York",
    country: "United States",
    postal_code: "11237",
    stars: 2,
    latitude: 40.6986,
    longitude: -73.9072,
    phone: "+17185553456",
    email: "contact@brooklynbackpacker.com"
  },
  # Tokyo Hotels - Quartiers abordables
  {
    name: "Capsule Inn Shinjuku",
    description: "Hôtel capsule typique japonais à Shinjuku. L'expérience authentique à prix mini, proche de la gare et des izakayas.",
    address: "1-23-4 Kabukicho, Shinjuku-ku",
    city: "Tokyo",
    country: "Japan",
    postal_code: "160-0021",
    stars: 2,
    latitude: 35.6938,
    longitude: 139.7034,
    phone: "+81335551111",
    email: "contact@capsuleinnshinjuku.com"
  },
  {
    name: "Ueno Budget Hotel",
    description: "Hôtel économique près du parc d'Ueno et ses musées. Quartier populaire avec marchés traditionnels et ambiance locale.",
    address: "4-8-2 Ueno, Taito-ku",
    city: "Tokyo",
    country: "Japan",
    postal_code: "110-0005",
    stars: 2,
    latitude: 35.7141,
    longitude: 139.7774,
    phone: "+81338352222",
    email: "contact@uenobudget.com"
  },
  {
    name: "Ikebukuro Traveler",
    description: "Hébergement simple dans le quartier animé d'Ikebukuro. Anime shops, restos pas chers et vie nocturne accessible.",
    address: "2-15-7 Minamiikebukuro, Toshima-ku",
    city: "Tokyo",
    country: "Japan",
    postal_code: "171-0022",
    stars: 2,
    latitude: 35.7295,
    longitude: 139.7109,
    phone: "+81339853333",
    email: "contact@ikebukurotraveler.com"
  }
]

hotels_data.each do |hotel_data|
  Hotel.find_or_create_by!(name: hotel_data[:name]) do |hotel|
    hotel.assign_attributes(hotel_data)
  end
end

puts "✅ #{Hotel.count} hotels created"
