module PriceHelper
  def format_price(amount, currency: "EUR")
    discounted_amount = (amount / 2).round(2)
    number_to_currency(discounted_amount, unit: "€", format: "%n %u", separator: ",", delimiter: " ")
  end

  def price_per_night_display(room)
    "#{format_price(room.price_per_night)} / nuit"
  end

  def total_price_display(booking)
    "#{format_price(booking.total_price)} (#{booking.nights} nuits)"
  end
end
