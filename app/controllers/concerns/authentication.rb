# Authentication concern for controllers
module Authentication
  extend ActiveSupport::Concern

  included do
    helper_method :current_user, :logged_in?
  end

  # Returns the currently logged in user (if any)
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # Returns true if user is logged in
  def logged_in?
    current_user.present?
  end

  # Filter to require authentication
  def require_login
    unless logged_in?
      store_location
      flash[:alert] = "Vous devez être connecté pour accéder à cette page"
      redirect_to login_path
    end
  end

  # Filter to require admin role
  def require_admin
    require_login
    return if performed?

    unless current_user&.admin?
      flash[:alert] = "Accès non autorisé"
      redirect_to root_path
    end
  end

  # Filter to redirect if already logged in
  def redirect_if_logged_in
    redirect_to root_path if logged_in?
  end

  # Log in a user
  def log_in(user)
    session[:user_id] = user.id
  end

  # Log out current user
  def log_out
    session.delete(:user_id)
    @current_user = nil
  end

  # Store location for friendly forwarding
  def store_location
    session[:forwarding_url] = request.original_url if request.get?
  end

  # Redirect to stored location or default
  def redirect_back_or(default)
    redirect_to(session[:forwarding_url] || default)
    session.delete(:forwarding_url)
  end
end
