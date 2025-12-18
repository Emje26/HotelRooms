# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Hotels", type: :request do
  describe "GET /hotels" do
    it "returns a successful response" do
      get hotels_path
      expect(response).to have_http_status(:success)
    end

    it "displays active hotels" do
      active_hotel = create(:hotel, active: true)
      inactive_hotel = create(:hotel, active: false)

      get hotels_path

      expect(response.body).to include(active_hotel.name)
      expect(response.body).not_to include(inactive_hotel.name)
    end
  end

  describe "GET /hotels/:id" do
    let(:hotel) { create(:hotel) }

    it "returns a successful response" do
      get hotel_path(hotel)
      expect(response).to have_http_status(:success)
    end

    it "displays the hotel details" do
      get hotel_path(hotel)
      expect(response.body).to include(hotel.name)
    end
  end

  describe "GET /hotels/:id with rooms" do
    let(:hotel) { create(:hotel) }
    let!(:active_room) { create(:room, hotel: hotel, active: true) }
    let!(:inactive_room) { create(:room, hotel: hotel, active: false) }

    it "displays only active rooms" do
      get hotel_path(hotel)

      expect(response.body).to include(active_room.name)
      expect(response.body).not_to include(inactive_room.name)
    end
  end
end
