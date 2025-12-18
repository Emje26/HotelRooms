module Admin
  class HotelsController < BaseController
    before_action :set_hotel, only: [:show, :edit, :update, :destroy]

    def index
      @pagy, @hotels = pagy(Hotel.includes(:rooms).order(created_at: :desc))
    end

    def show
      @rooms = @hotel.rooms.includes(:amenities)
    end

    def new
      @hotel = Hotel.new
    end

    def create
      @hotel = Hotel.new(hotel_params)

      if @hotel.save
        flash[:notice] = "Hôtel créé avec succès"
        redirect_to admin_hotel_path(@hotel)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @hotel.update(hotel_params)
        flash[:notice] = "Hôtel mis à jour"
        redirect_to admin_hotel_path(@hotel)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @hotel.destroy
      flash[:notice] = "Hôtel supprimé"
      redirect_to admin_hotels_path
    end

    private

    def set_hotel
      @hotel = Hotel.find_by!(slug: params[:id])
    end

    def hotel_params
      params.require(:hotel).permit(
        :name, :description, :address, :city, :country, :postal_code,
        :latitude, :longitude, :stars, :phone, :email,
        :check_in_time, :check_out_time, :active,
        :cover_image, images: []
      )
    end
  end
end
