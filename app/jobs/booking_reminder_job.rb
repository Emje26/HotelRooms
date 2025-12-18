class BookingReminderJob < ApplicationJob
  queue_as :default

  def perform
    # Find bookings with check-in tomorrow
    bookings = Booking.confirmed
                      .where(check_in: Date.tomorrow)
                      .includes(:user, room: :hotel)

    bookings.find_each do |booking|
      BookingMailer.reminder(booking).deliver_later
      Rails.logger.info("Reminder sent for booking #{booking.confirmation_number}")
    end
  end
end
