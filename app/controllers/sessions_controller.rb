class SessionsController < ApplicationController
  before_action :redirect_if_logged_in, only: [:new, :create]

  def new
  end

  def create
    user = User.find_by(email: params[:email]&.downcase)

    if user&.authenticate(params[:password])
      log_in(user)
      flash[:notice] = I18n.t("flash.session.created")
      redirect_back_or(root_path)
    else
      flash.now[:alert] = I18n.t("flash.session.invalid")
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    log_out
    flash[:notice] = I18n.t("flash.session.destroyed")
    redirect_to root_path
  end
end
