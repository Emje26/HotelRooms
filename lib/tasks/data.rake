# frozen_string_literal: true

namespace :data do
  desc "Import hotels from CSV file"
  task :import_hotels, [:file_path] => :environment do |_t, args|
    require "csv"

    file_path = args[:file_path]

    unless file_path && File.exist?(file_path)
      puts "Error: Please provide a valid file path"
      puts "Usage: rake data:import_hotels[path/to/hotels.csv]"
      exit 1
    end

    puts "Importing hotels from #{file_path}..."

    CSV.foreach(file_path, headers: true) do |row|
      hotel = Hotel.find_or_initialize_by(name: row["name"])
      hotel.assign_attributes(
        description: row["description"],
        address: row["address"],
        city: row["city"],
        country: row["country"],
        stars: row["stars"].to_i,
        active: row["active"] == "true"
      )

      if hotel.save
        puts "  ✓ #{hotel.persisted? ? 'Updated' : 'Created'}: #{hotel.name}"
      else
        puts "  ✗ Failed: #{hotel.name} - #{hotel.errors.full_messages.join(', ')}"
      end
    end

    puts "Done!"
  end

  desc "Import rooms from CSV file"
  task :import_rooms, [:file_path] => :environment do |_t, args|
    require "csv"

    file_path = args[:file_path]

    unless file_path && File.exist?(file_path)
      puts "Error: Please provide a valid file path"
      puts "Usage: rake data:import_rooms[path/to/rooms.csv]"
      exit 1
    end

    puts "Importing rooms from #{file_path}..."

    CSV.foreach(file_path, headers: true) do |row|
      hotel = Hotel.find_by(name: row["hotel_name"])

      unless hotel
        puts "  ✗ Skipped: Hotel '#{row['hotel_name']}' not found"
        next
      end

      room = hotel.rooms.find_or_initialize_by(name: row["name"])
      room.assign_attributes(
        description: row["description"],
        room_type: row["room_type"],
        capacity: row["capacity"].to_i,
        price_per_night: row["price_per_night"].to_d,
        size_sqm: row["size_sqm"].to_i,
        active: row["active"] == "true"
      )

      if room.save
        puts "  ✓ #{room.persisted? ? 'Updated' : 'Created'}: #{room.name} (#{hotel.name})"
      else
        puts "  ✗ Failed: #{room.name} - #{room.errors.full_messages.join(', ')}"
      end
    end

    puts "Done!"
  end

  desc "Export hotels to CSV"
  task export_hotels: :environment do
    require "csv"

    file_path = Rails.root.join("tmp", "exports", "hotels_#{Date.current.iso8601}.csv")
    FileUtils.mkdir_p(File.dirname(file_path))

    CSV.open(file_path, "wb") do |csv|
      csv << %w[id name description address city country stars active rooms_count average_rating]

      Hotel.includes(:rooms, :reviews).find_each do |hotel|
        csv << [
          hotel.id,
          hotel.name,
          hotel.description,
          hotel.address,
          hotel.city,
          hotel.country,
          hotel.stars,
          hotel.active,
          hotel.rooms.count,
          hotel.average_rating
        ]
      end
    end

    puts "Exported to #{file_path}"
  end

  desc "Export bookings to CSV"
  task :export_bookings, [:from_date, :to_date] => :environment do |_t, args|
    require "csv"

    from_date = args[:from_date] ? Date.parse(args[:from_date]) : 30.days.ago.to_date
    to_date = args[:to_date] ? Date.parse(args[:to_date]) : Date.current

    file_path = Rails.root.join("tmp", "exports", "bookings_#{from_date.iso8601}_#{to_date.iso8601}.csv")
    FileUtils.mkdir_p(File.dirname(file_path))

    bookings = Booking.where(created_at: from_date.beginning_of_day..to_date.end_of_day)
                      .includes(:user, room: :hotel)

    CSV.open(file_path, "wb") do |csv|
      csv << %w[confirmation_number user_name user_email hotel room check_in check_out nights guests status total_price created_at]

      bookings.find_each do |booking|
        csv << [
          booking.confirmation_number,
          booking.user.full_name,
          booking.user.email,
          booking.room.hotel.name,
          booking.room.name,
          booking.check_in.iso8601,
          booking.check_out.iso8601,
          booking.nights,
          booking.guests_count,
          booking.status,
          booking.total_price,
          booking.created_at.iso8601
        ]
      end
    end

    puts "Exported #{bookings.count} bookings to #{file_path}"
  end

  desc "Clean up old data"
  task cleanup: :environment do
    puts "Cleaning up old data..."

    # Archive completed bookings older than 2 years
    old_bookings = Booking.completed.where("check_out < ?", 2.years.ago)
    puts "Found #{old_bookings.count} old completed bookings (keeping in database)"

    # You could add archiving logic here

    puts "Done!"
  end
end
