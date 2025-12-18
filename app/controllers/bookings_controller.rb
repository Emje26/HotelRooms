class BookingsController < ApplicationController
  before_action :require_login
  before_action :set_booking, only: [:show, :cancel]

  def index
    @bookings = current_user.bookings
                            .includes(room: :hotel)
                            .order(created_at: :desc)

    @upcoming_bookings = @bookings.upcoming.confirmed_or_pending
    @past_bookings = @bookings.past
    @cancelled_bookings = @bookings.cancelled
  end

  def show
  end

  def new
    @room = Room.active.find(params[:room_id])
    @booking = current_user.bookings.new(
      room: @room,
      check_in: params[:check_in],
      check_out: params[:check_out],
      guests_count: params[:guests] || 1
    )
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Chambre non trouvée"
    redirect_to hotels_path
  end

  def create
    unless params[:booking].present?
      flash[:alert] = "Données de réservation manquantes"
      redirect_to hotels_path and return
    end

    result = Bookings::Creator.call(
      user: current_user,
      room_id: booking_params[:room_id],
      check_in: booking_params[:check_in],
      check_out: booking_params[:check_out],
      guests_count: booking_params[:guests_count],
      special_requests: booking_params[:special_requests],
      email: booking_params[:email]
    )

    if result.success?
      flash[:notice] = I18n.t("flash.booking.created")
      redirect_to booking_path(result.booking)
    else
      @room = Room.find_by(id: booking_params[:room_id])
      if @room.nil?
        flash[:alert] = "Chambre non trouvée"
        redirect_to hotels_path and return
      end
      @booking = result.booking || current_user.bookings.new
      flash.now[:alert] = result.errors.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def cancel
    if @booking.cancel!
      flash[:notice] = I18n.t("flash.booking.cancelled")
    else
      flash[:alert] = "Impossible d'annuler cette réservation"
    end
    redirect_to bookings_path
  end

  private

  def set_booking
    @booking = current_user.bookings.includes(room: :hotel).find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Réservation non trouvée"
    redirect_to bookings_path
  end

  def booking_params
    params.require(:booking).permit(:room_id, :check_in, :check_out, :guests_count, :special_requests, :email)
  end
end
