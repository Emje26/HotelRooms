class CleanupExpiredBookingsJob < ApplicationJob
  queue_as :low

  def perform
    # Cancel pending bookings that were created more than 24 hours ago
    expired_bookings = Booking.pending
                              .where("created_at < ?", 24.hours.ago)

    expired_bookings.find_each do |booking|
      booking.update!(status: :cancelled, cancelled_at: Time.current)
      Rails.logger.info("Expired booking #{booking.confirmation_number} cancelled")
    end

    # Mark completed bookings
    completed_bookings = Booking.confirmed
                                .where("check_out < ?", Date.current)

    completed_bookings.find_each do |booking|
      booking.update!(status: :completed)
      Rails.logger.info("Booking #{booking.confirmation_number} marked as completed")
    end
  end
end
