module Admin
  class DashboardController < BaseController
    def index
      @total_hotels = Hotel.count
      @total_rooms = Room.count
      @total_bookings = Booking.count
      @total_users = User.count
      @recent_bookings = Booking.includes(:user, room: :hotel).order(created_at: :desc).limit(10)
      @revenue_this_month = Booking.confirmed.where("created_at >= ?", Date.current.beginning_of_month).sum(:total_price)
    end
  end
end
