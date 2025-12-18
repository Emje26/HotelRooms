module Rooms
  class AvailabilityChecker
    def initialize(room:, check_in:, check_out:)
      @room = room
      @check_in = check_in.is_a?(String) ? Date.parse(check_in) : check_in
      @check_out = check_out.is_a?(String) ? Date.parse(check_out) : check_out
    end

    def available?
      return false unless valid_dates?
      return false unless @room.active?

      !conflicting_bookings_exist?
    end

    def conflicting_bookings
      @room.bookings
           .confirmed_or_pending
           .overlapping(@check_in, @check_out)
    end

    private

    def valid_dates?
      @check_in.present? &&
        @check_out.present? &&
        @check_out > @check_in &&
        @check_in >= Date.current
    end

    def conflicting_bookings_exist?
      conflicting_bookings.exists?
    end
  end
end
