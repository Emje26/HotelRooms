# frozen_string_literal: true

namespace :bookings do
  desc "Complete all bookings that have ended"
  task complete_ended: :environment do
    puts "Completing ended bookings..."

    bookings = Booking.confirmed.where("check_out < ?", Date.current)
    count = bookings.count

    bookings.find_each do |booking|
      booking.update!(status: :completed)
      puts "  Completed booking #{booking.confirmation_number}"
    end

    puts "Done! Completed #{count} bookings."
  end

  desc "Send reminders for upcoming check-ins (tomorrow)"
  task send_reminders: :environment do
    puts "Sending check-in reminders..."

    bookings = Booking.confirmed.where(check_in: Date.tomorrow)
    count = bookings.count

    bookings.find_each do |booking|
      BookingReminderJob.perform_later(booking.id)
      puts "  Queued reminder for booking #{booking.confirmation_number}"
    end

    puts "Done! Queued #{count} reminders."
  end

  desc "Cancel expired pending bookings (older than 24 hours)"
  task cancel_expired: :environment do
    puts "Cancelling expired pending bookings..."

    bookings = Booking.pending.where("created_at < ?", 24.hours.ago)
    count = bookings.count

    bookings.find_each do |booking|
      booking.update!(status: :cancelled)
      puts "  Cancelled booking #{booking.confirmation_number}"
    end

    puts "Done! Cancelled #{count} bookings."
  end

  desc "Generate daily booking report"
  task daily_report: :environment do
    puts "Generating daily booking report..."

    today = Date.current
    yesterday = today - 1.day

    new_bookings = Booking.where(created_at: yesterday.beginning_of_day..yesterday.end_of_day)
    check_ins_today = Booking.confirmed.where(check_in: today)
    check_outs_today = Booking.where(check_out: today)

    puts "\n=== Daily Booking Report (#{yesterday.strftime('%d/%m/%Y')}) ==="
    puts "New bookings: #{new_bookings.count}"
    puts "Revenue: #{new_bookings.sum(:total_price)} €"
    puts "\n=== Today (#{today.strftime('%d/%m/%Y')}) ==="
    puts "Check-ins: #{check_ins_today.count}"
    puts "Check-outs: #{check_outs_today.count}"
    puts "=" * 50
  end

  desc "Run all maintenance tasks"
  task maintenance: [:complete_ended, :cancel_expired] do
    puts "\nAll maintenance tasks completed!"
  end
end
