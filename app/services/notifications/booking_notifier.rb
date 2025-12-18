module Notifications
  class BookingNotifier
    def self.booking_created(booking)
      new(booking).booking_created
    end

    def self.booking_cancelled(booking)
      new(booking).booking_cancelled
    end

    def self.booking_reminder(booking)
      new(booking).booking_reminder
    end

    def initialize(booking)
      @booking = booking
      @user = booking.user
    end

    def booking_created
      # Send email
      BookingMailer.confirmation(@booking).deliver_later

      # Could also send push notification, SMS, etc.
      Rails.logger.info("Booking #{@booking.confirmation_number} notification sent to #{@user.email}")
    end

    def booking_cancelled
      BookingMailer.cancellation(@booking).deliver_later

      Rails.logger.info("Cancellation notification sent for booking #{@booking.confirmation_number}")
    end

    def booking_reminder
      BookingMailer.reminder(@booking).deliver_later

      Rails.logger.info("Reminder sent for booking #{@booking.confirmation_number}")
    end
  end
end
