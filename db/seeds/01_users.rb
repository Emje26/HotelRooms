# Users seeds
puts "Creating users..."

# Admin user
User.find_or_create_by!(email: "admin@hotelrooms.com") do |user|
  user.password = "password123"
  user.first_name = "Admin"
  user.last_name = "HotelRooms"
  user.role = :admin
  user.phone = "+33600000000"
end

# Test users
5.times do |i|
  User.find_or_create_by!(email: "user#{i + 1}@example.com") do |user|
    user.password = "password123"
    user.first_name = "User"
    user.last_name = "Test#{i + 1}"
    user.role = :guest
    user.phone = "+336000000#{i + 1}#{i + 1}"
  end
end

puts "✅ #{User.count} users created"
