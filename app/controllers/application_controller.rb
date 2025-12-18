class ApplicationController < ActionController::Base
  include Pagy::Backend
  include Authentication

  helper_method :current_user, :logged_in?

  private

  def set_locale
    I18n.locale = params[:locale] || I18n.default_locale
  end
end
