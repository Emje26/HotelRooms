class UserMailer < ApplicationMailer
  def welcome(user)
    @user = user

    mail(
      to: @user.email,
      subject: "Bienvenue sur HotelRooms !"
    )
  end

  def reset_password(user)
    @user = user
    @reset_url = edit_password_reset_url(token: @user.reset_password_token)

    mail(
      to: @user.email,
      subject: "Réinitialisation de votre mot de passe"
    )
  end
end
