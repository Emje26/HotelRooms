module Bookings
  class CancellationService
    Result = Struct.new(:success?, :booking, :errors, :refund_amount, keyword_init: true)

    FULL_REFUND_DAYS = 7
    PARTIAL_REFUND_DAYS = 3
    PARTIAL_REFUND_PERCENTAGE = 0.5

    def self.call(booking:)
      new(booking: booking).call
    end

    def initialize(booking:)
      @booking = booking
      @errors = []
    end

    def call
      validate!
      return failure_result if @errors.any?

      refund_amount = calculate_refund
      cancel_booking!

      send_cancellation_email
      success_result(refund_amount)
    rescue StandardError => e
      Rails.logger.error("Booking cancellation failed: #{e.message}")
      @errors << "Une erreur est survenue lors de l'annulation"
      failure_result
    end

    private

    def validate!
      unless @booking.can_cancel?
        @errors << "Cette réservation ne peut pas être annulée"
      end
    end

    def calculate_refund
      days_until_checkin = (@booking.check_in - Date.current).to_i

      if days_until_checkin >= FULL_REFUND_DAYS
        @booking.total_price
      elsif days_until_checkin >= PARTIAL_REFUND_DAYS
        (@booking.total_price * PARTIAL_REFUND_PERCENTAGE).round(2)
      else
        0
      end
    end

    def cancel_booking!
      @booking.update!(
        status: :cancelled,
        cancelled_at: Time.current
      )
    end

    def send_cancellation_email
      BookingMailer.cancellation(@booking).deliver_later
    end

    def success_result(refund_amount)
      Result.new(
        success?: true,
        booking: @booking,
        errors: [],
        refund_amount: refund_amount
      )
    end

    def failure_result
      Result.new(
        success?: false,
        booking: @booking,
        errors: @errors,
        refund_amount: 0
      )
    end
  end
end
