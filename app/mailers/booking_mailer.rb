class BookingMailer < ApplicationMailer
  def confirmation(booking)
    @booking = booking
    @user = booking.user
    @room = booking.room
    @hotel = @room.hotel

    mail(
      to: @user.email,
      subject: "Confirmation de réservation ##{@booking.confirmation_number}"
    )
  end

  def cancellation(booking)
    @booking = booking
    @user = booking.user
    @room = booking.room
    @hotel = @room.hotel

    mail(
      to: @user.email,
      subject: "Annulation de réservation ##{@booking.confirmation_number}"
    )
  end

  def reminder(booking)
    @booking = booking
    @user = booking.user
    @room = booking.room
    @hotel = @room.hotel

    mail(
      to: @user.email,
      subject: "Rappel : Votre séjour commence demain !"
    )
  end
end
