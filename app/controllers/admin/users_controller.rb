module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:show, :update, :destroy]

    def index
      @users = User.order(created_at: :desc)
      @users = @users.where(role: params[:role]) if params[:role].present?
      @pagy, @users = pagy(@users)
    end

    def show
      @bookings = @user.bookings.includes(room: :hotel).order(created_at: :desc).limit(10)
    end

    def update
      if @user.update(user_params)
        flash[:notice] = "Utilisateur mis à jour"
        redirect_to admin_user_path(@user)
      else
        render :show, status: :unprocessable_entity
      end
    end

    def destroy
      if @user.admin? && User.admin.count == 1
        flash[:alert] = "Impossible de supprimer le dernier administrateur"
      else
        @user.destroy
        flash[:notice] = "Utilisateur supprimé"
      end
      redirect_to admin_users_path
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:role, :first_name, :last_name, :email, :phone)
    end
  end
end
