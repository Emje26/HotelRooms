module Admin
  class RoomsController < BaseController
    before_action :set_room, only: [:show, :edit, :update, :destroy]

    def index
      @pagy, @rooms = pagy(Room.includes(:hotel).order(created_at: :desc))
    end

    def show
    end

    def new
      @room = Room.new
      @room.hotel_id = params[:hotel_id] if params[:hotel_id]
      @hotels = Hotel.active.order(:name)
    end

    def create
      @room = Room.new(room_params)

      if @room.save
        flash[:notice] = "Chambre créée avec succès"
        redirect_to admin_room_path(@room)
      else
        @hotels = Hotel.active.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @hotels = Hotel.active.order(:name)
    end

    def update
      if @room.update(room_params)
        flash[:notice] = "Chambre mise à jour"
        redirect_to admin_room_path(@room)
      else
        @hotels = Hotel.active.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @room.bookings.confirmed_or_pending.exists?
        flash[:alert] = "Impossible de supprimer une chambre avec des réservations actives"
      else
        @room.destroy
        flash[:notice] = "Chambre supprimée"
      end
      redirect_to admin_rooms_path
    end

    private

    def set_room
      @room = Room.includes(:hotel, :amenities).find(params[:id])
    end

    def room_params
      params.require(:room).permit(
        :hotel_id, :name, :room_type, :capacity, :price_per_night,
        :description, :floor, :room_number, :size_sqm, :active,
        amenity_ids: [], images: []
      )
    end
  end
end
