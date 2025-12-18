module ApplicationHelper
  include Pagy::Frontend

  def page_title(title = nil)
    base_title = "HotelRooms"
    title.present? ? "#{title} | #{base_title}" : base_title
  end

  def flash_class(type)
    case type.to_sym
    when :notice, :success
      "alert-success"
    when :alert, :error
      "alert-danger"
    when :warning
      "alert-warning"
    else
      "alert-info"
    end
  end

  def active_link_class(path)
    current_page?(path) ? "active" : ""
  end

  def stars_display(count)
    "★" * count + "☆" * (5 - count)
  end
end
