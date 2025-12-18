# frozen_string_literal: true

module AuthenticationHelpers
  def sign_in(user)
    post session_path, params: { email: user.email, password: "password123" }
  end

  def sign_in_as_admin
    admin = create(:user, :admin)
    sign_in(admin)
    admin
  end

  def current_user
    User.find_by(id: session[:user_id])
  end
end
