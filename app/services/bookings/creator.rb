module Bookings
  class Creator
    Result = Struct.new(:success?, :booking, :errors, keyword_init: true)

    def self.call(**args)
      new(**args).call
    end

    def initialize(user:, room_id:, check_in:, check_out:, guests_count:, special_requests: nil, email: nil)
      @user = user
      @room = Room.find_by(id: room_id)
      @check_in = check_in.is_a?(String) ? Date.parse(check_in) : check_in
      @check_out = check_out.is_a?(String) ? Date.parse(check_out) : check_out
      @guests_count = guests_count.to_i
      @special_requests = special_requests
      @email = email
      @errors = []
    end

    def call
      validate!
      return failure_result if @errors.any?

      booking = create_booking
      return failure_result(booking) unless booking.persisted?

      begin
        send_confirmation_email(booking)
      rescue => e
        Rails.logger.error("Email sending failed: #{e.message}")
        # On continue même si l'email échoue
      end

      success_result(booking)
    rescue StandardError => e
      Rails.logger.error("Booking creation failed: #{e.message}")
      Rails.logger.error(e.backtrace.first(5).join("\n"))
      @errors << "Une erreur est survenue lors de la création de la réservation: #{e.message}"
      failure_result
    end

    private

    def validate!
      @errors << "Chambre introuvable" if @room.nil?
      @errors << "Chambre inactive" if @room && !@room.active?
      @errors << "Date d'arrivée requise" if @check_in.blank?
      @errors << "Date de départ requise" if @check_out.blank?

      return if @errors.any?

      validate_dates!
      validate_capacity!
      validate_availability!
    end

    def validate_dates!
      if @check_out <= @check_in
        @errors << "La date de départ doit être après la date d'arrivée"
      end

      if @check_in < Date.current
        @errors << "La date d'arrivée ne peut pas être dans le passé"
      end
    end

    def validate_capacity!
      if @guests_count > @room.capacity
        @errors << "Le nombre de voyageurs dépasse la capacité de la chambre"
      end
    end

    def validate_availability!
      checker = Rooms::AvailabilityChecker.new(
        room: @room,
        check_in: @check_in,
        check_out: @check_out
      )

      unless checker.available?
        @errors << "Cette chambre n'est pas disponible pour ces dates"
      end
    end

    def create_booking
      calculator = Rooms::PriceCalculator.new(
        room: @room,
        check_in: @check_in,
        check_out: @check_out,
        guests_count: @guests_count
      )

      booking = @user.bookings.new(
        room: @room,
        check_in: @check_in,
        check_out: @check_out,
        guests_count: @guests_count,
        total_price: calculator.total_price,
        special_requests: @special_requests,
        email: @email,
        status: :pending
      )

      booking.save
      @errors.concat(booking.errors.full_messages) unless booking.persisted?
      booking
    end

    def send_confirmation_email(booking)
      BookingMailer.confirmation(booking).deliver_later
    end

    def success_result(booking)
      Result.new(success?: true, booking: booking, errors: [])
    end

    def failure_result(booking = nil)
      Result.new(success?: false, booking: booking, errors: @errors)
    end
  end
end
