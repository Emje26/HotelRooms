module BookingsHelper
  def booking_status_badge(status)
    classes = case status.to_sym
              when :pending
                "badge bg-warning text-dark"
              when :confirmed
                "badge bg-success"
              when :cancelled
                "badge bg-danger"
              when :completed
                "badge bg-secondary"
              else
                "badge bg-info"
              end

    content_tag(:span, I18n.t("enums.booking.status.#{status}"), class: classes)
  end

  def booking_nights_text(booking)
    nights = booking.nights
    nights == 1 ? "1 nuit" : "#{nights} nuits"
  end

  def booking_dates_display(booking)
    "#{l(booking.check_in, format: :short)} → #{l(booking.check_out, format: :short)}"
  end
end
