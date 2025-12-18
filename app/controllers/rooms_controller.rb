class RoomsController < ApplicationController
  before_action :set_room, only: [:show]

  def index
    @hotel = Hotel.active.find_by!(slug: params[:hotel_id])
    @rooms = @hotel.rooms.active
                   .includes(:amenities, images_attachments: :blob)
                   .by_type(params[:room_type])
                   .by_capacity(params[:capacity])

    if params[:min_price].present? || params[:max_price].present?
      @rooms = @rooms.by_price_range(params[:min_price], params[:max_price])
    end

    @pagy, @rooms = pagy(@rooms.order(:price_per_night))
  end

  def show
    @hotel = @room.hotel
    @similar_rooms = @hotel.rooms.active
                           .where(room_type: @room.room_type)
                           .where.not(id: @room.id)
                           .limit(3)
  end

  private

  def set_room
    @room = Room.active.includes(:hotel, :amenities).find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Chambre non trouvée"
    redirect_to hotels_path
  end
end
