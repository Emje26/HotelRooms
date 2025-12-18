class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_hotel

  def create
    @review = @hotel.reviews.new(review_params)
    @review.user = current_user

    if @review.save
      flash[:notice] = "Votre avis a été publié"
      redirect_to hotel_path(@hotel)
    else
      flash[:alert] = @review.errors.full_messages.join(", ")
      redirect_to hotel_path(@hotel)
    end
  end

  def destroy
    @review = current_user.reviews.find(params[:id])
    @review.destroy
    flash[:notice] = "Avis supprimé"
    redirect_to hotel_path(@review.hotel)
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Avis non trouvé"
    redirect_to hotels_path
  end

  private

  def set_hotel
    @hotel = Hotel.find_by!(slug: params[:hotel_id])
  end

  def review_params
    params.require(:review).permit(:rating, :title, :content)
  end
end
