# Seeds principal - charge tous les fichiers de seeds
Dir[Rails.root.join("db/seeds/*.rb")].sort.each do |file|
  puts "Loading seed file: #{file}"
  require file
end

puts "✅ Seeds loaded successfully!"
