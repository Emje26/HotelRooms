# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Hotel Search", type: :system do
  let!(:paris_hotel) { create(:hotel, name: "Hotel Paris", city: "Paris", active: true) }
  let!(:lyon_hotel) { create(:hotel, name: "Hotel Lyon", city: "Lyon", active: true) }
  let!(:paris_room) { create(:room, hotel: paris_hotel, capacity: 2, active: true) }
  let!(:lyon_room) { create(:room, hotel: lyon_hotel, capacity: 4, active: true) }

  before do
    driven_by(:rack_test)
  end

  describe "browsing hotels" do
    it "displays all active hotels" do
      visit hotels_path

      expect(page).to have_content("Hotel Paris")
      expect(page).to have_content("Hotel Lyon")
    end

    it "does not display inactive hotels" do
      create(:hotel, name: "Closed Hotel", active: false)

      visit hotels_path

      expect(page).not_to have_content("Closed Hotel")
    end
  end

  describe "filtering hotels" do
    it "filters by city" do
      visit hotels_path

      fill_in "Destination", with: "Paris"
      click_button "Rechercher"

      expect(page).to have_content("Hotel Paris")
      expect(page).not_to have_content("Hotel Lyon")
    end
  end

  describe "searching rooms" do
    it "shows available rooms for selected dates" do
      visit rooms_path

      fill_in "Date d'arrivée", with: Date.tomorrow
      fill_in "Date de départ", with: Date.tomorrow + 3
      fill_in "Voyageurs", with: 2

      click_button "Rechercher"

      expect(page).to have_content(paris_room.name)
      expect(page).to have_content(lyon_room.name)
    end

    it "filters rooms by capacity" do
      visit rooms_path

      fill_in "Date d'arrivée", with: Date.tomorrow
      fill_in "Date de départ", with: Date.tomorrow + 3
      fill_in "Voyageurs", with: 3

      click_button "Rechercher"

      expect(page).not_to have_content(paris_room.name) # capacity 2
      expect(page).to have_content(lyon_room.name) # capacity 4
    end
  end

  describe "hotel details" do
    it "shows hotel information" do
      visit hotel_path(paris_hotel)

      expect(page).to have_content("Hotel Paris")
      expect(page).to have_content("Paris")
      expect(page).to have_content(paris_room.name)
    end

    it "shows room information" do
      visit hotel_path(paris_hotel)

      expect(page).to have_content(paris_room.name)
      expect(page).to have_content(paris_room.price_per_night)
    end
  end
end
