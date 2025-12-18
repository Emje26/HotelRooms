class HotelsController < ApplicationController
  before_action :set_hotel, only: [:show]

  def index
    @hotels = Hotel.active
                   .includes(:rooms, :reviews, cover_image_attachment: :blob)
                   .by_city(params[:city])
                   .by_stars(params[:stars])

    @hotels = @hotels.where("name ILIKE ?", "%#{params[:query]}%") if params[:query].present?

    # Filtre par accessibilité handicapés
    if params[:accessibility].present? && params[:accessibility] == "true"
      accessibility_amenity = Amenity.find_by(name: "Accessibilité Handicapés")
      if accessibility_amenity
        @hotels = @hotels.joins(rooms: :amenities)
                         .where(amenities: { id: accessibility_amenity.id })
                         .distinct
      end
    end

    @pagy, @hotels = pagy(@hotels.order(created_at: :desc))
  end

  def show
    @rooms = @hotel.rooms.active.includes(:amenities, images_attachments: :blob)
    @reviews = @hotel.reviews.includes(:user).recent.limit(10)

    # Search params for room filtering
    if params[:check_in].present? && params[:check_out].present?
      check_in = Date.parse(params[:check_in])
      check_out = Date.parse(params[:check_out])
      @rooms = @rooms.select { |room| room.available?(check_in, check_out) }
    end
  end

  private

  def set_hotel
    @hotel = Hotel.active.find_by!(slug: params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Hôtel non trouvé"
    redirect_to hotels_path
  end
end
