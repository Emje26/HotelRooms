# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Booking Flow", type: :system do
  let(:user) { create(:user) }
  let(:hotel) { create(:hotel, name: "Grand Hotel Paris") }
  let!(:room) { create(:room, hotel: hotel, name: "Suite Royale", capacity: 2, price_per_night: 200, active: true) }

  before do
    driven_by(:rack_test)
  end

  describe "making a booking" do
    before do
      sign_in(user)
    end

    it "allows a user to book a room" do
      visit hotel_path(hotel)

      expect(page).to have_content("Suite Royale")
      expect(page).to have_content("200")

      click_link "Réserver"

      fill_in "Date d'arrivée", with: Date.tomorrow
      fill_in "Date de départ", with: Date.tomorrow + 3
      fill_in "Nombre de voyageurs", with: 2

      click_button "Confirmer la réservation"

      expect(page).to have_content("Réservation confirmée")
      expect(Booking.count).to eq(1)
    end
  end

  describe "viewing bookings" do
    let!(:booking) { create(:booking, user: user, room: room, check_in: Date.tomorrow, check_out: Date.tomorrow + 2) }

    before do
      sign_in(user)
    end

    it "shows user's bookings" do
      visit bookings_path

      expect(page).to have_content(booking.confirmation_number)
      expect(page).to have_content("Suite Royale")
    end

    it "allows viewing booking details" do
      visit bookings_path

      click_link booking.confirmation_number

      expect(page).to have_content("Grand Hotel Paris")
      expect(page).to have_content("Suite Royale")
    end
  end

  describe "cancelling a booking" do
    let!(:booking) { create(:booking, :confirmed, user: user, room: room, check_in: Date.tomorrow, check_out: Date.tomorrow + 2) }

    before do
      sign_in(user)
    end

    it "allows a user to cancel a booking" do
      visit booking_path(booking)

      click_button "Annuler la réservation"

      expect(page).to have_content("annulée")
      expect(booking.reload.status).to eq("cancelled")
    end
  end
end
