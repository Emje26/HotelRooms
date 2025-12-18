module Admin
  class BookingsController < BaseController
    before_action :set_booking, only: [:show, :update]

    def index
      @bookings = Booking.includes(:user, room: :hotel).order(created_at: :desc)

      @bookings = @bookings.where(status: params[:status]) if params[:status].present?

      @pagy, @bookings = pagy(@bookings)
    end

    def show
    end

    def update
      if @booking.update(booking_params)
        flash[:notice] = "Réservation mise à jour"
        redirect_to admin_booking_path(@booking)
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def set_booking
      @booking = Booking.includes(:user, room: :hotel).find(params[:id])
    end

    def booking_params
      params.require(:booking).permit(:status)
    end
  end
end
