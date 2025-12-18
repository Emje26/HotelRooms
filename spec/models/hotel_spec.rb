# frozen_string_literal: true

require "rails_helper"

RSpec.describe Hotel, type: :model do
  describe "associations" do
    it { should have_many(:rooms).dependent(:destroy) }
    it { should have_many(:reviews).dependent(:destroy) }
    it { should have_many(:bookings).through(:rooms) }
  end

  describe "validations" do
    subject { build(:hotel) }

    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:address) }
    it { should validate_presence_of(:city) }
    it { should validate_presence_of(:country) }
    it { should validate_inclusion_of(:stars).in_range(1..5) }
    it { should validate_uniqueness_of(:slug) }
  end

  describe "scopes" do
    describe ".active" do
      it "returns only active hotels" do
        active_hotel = create(:hotel, active: true)
        inactive_hotel = create(:hotel, active: false)

        expect(Hotel.active).to include(active_hotel)
        expect(Hotel.active).not_to include(inactive_hotel)
      end
    end

    describe ".by_city" do
      it "filters hotels by city" do
        paris_hotel = create(:hotel, city: "Paris")
        lyon_hotel = create(:hotel, city: "Lyon")

        expect(Hotel.by_city("Paris")).to include(paris_hotel)
        expect(Hotel.by_city("Paris")).not_to include(lyon_hotel)
      end
    end
  end

  describe "#average_rating" do
    it "returns the average rating" do
      hotel = create(:hotel)
      user1 = create(:user)
      user2 = create(:user)

      create(:review, hotel: hotel, user: user1, rating: 4)
      create(:review, hotel: hotel, user: user2, rating: 5)

      expect(hotel.average_rating).to eq(4.5)
    end

    it "returns 0 when there are no reviews" do
      hotel = create(:hotel)
      expect(hotel.average_rating).to eq(0)
    end
  end

  describe "#location" do
    it "returns city and country" do
      hotel = build(:hotel, city: "Paris", country: "France")
      expect(hotel.location).to eq("Paris, France")
    end
  end
end
