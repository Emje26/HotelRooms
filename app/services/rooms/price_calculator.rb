module Rooms
  class PriceCalculator
    SEASONAL_RATES = {
      high: 1.3,    # July, August, December
      medium: 1.15, # April, May, June, September, October
      low: 1.0      # January, February, March, November
    }.freeze

    HIGH_SEASON_MONTHS = [7, 8, 12].freeze
    MEDIUM_SEASON_MONTHS = [4, 5, 6, 9, 10].freeze

    def initialize(room:, check_in:, check_out:, guests_count: 1)
      @room = room
      @check_in = check_in.is_a?(String) ? Date.parse(check_in) : check_in
      @check_out = check_out.is_a?(String) ? Date.parse(check_out) : check_out
      @guests_count = guests_count
    end

    def total_price
      return 0 unless valid?

      nights_breakdown.sum { |_, price| price }
    end

    def nights
      (@check_out - @check_in).to_i
    end

    def nights_breakdown
      breakdown = {}

      (@check_in...@check_out).each do |date|
        rate = seasonal_rate(date)
        price = @room.price_per_night * rate
        breakdown[date] = price.round(2)
      end

      breakdown
    end

    def average_nightly_rate
      return 0 unless nights.positive?

      (total_price / nights).round(2)
    end

    private

    def valid?
      @room.present? && @check_in.present? && @check_out.present? && @check_out > @check_in
    end

    def seasonal_rate(date)
      month = date.month

      if HIGH_SEASON_MONTHS.include?(month)
        SEASONAL_RATES[:high]
      elsif MEDIUM_SEASON_MONTHS.include?(month)
        SEASONAL_RATES[:medium]
      else
        SEASONAL_RATES[:low]
      end
    end
  end
end
