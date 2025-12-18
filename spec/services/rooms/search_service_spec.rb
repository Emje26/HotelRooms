# frozen_string_literal: true

require "rails_helper"

RSpec.describe Rooms::SearchService, type: :service do
  let(:hotel) { create(:hotel, city: "Paris", active: true) }
  let(:check_in) { Date.tomorrow }
  let(:check_out) { check_in + 3.days }
  let!(:available_room) { create(:room, hotel: hotel, capacity: 2, active: true) }
  let!(:booked_room) { create(:room, hotel: hotel, capacity: 2, active: true) }
  let!(:inactive_room) { create(:room, hotel: hotel, capacity: 2, active: false) }
  let(:user) { create(:user) }

  before do
    create(:booking, :confirmed, room: booked_room, user: user, check_in: check_in, check_out: check_out)
  end

  describe "#call" do
    context "with basic filters" do
      subject { described_class.new(check_in: check_in, check_out: check_out) }

      it "returns available rooms" do
        result = subject.call
        expect(result).to include(available_room)
        expect(result).not_to include(booked_room)
        expect(result).not_to include(inactive_room)
      end
    end

    context "with city filter" do
      let(:other_city_hotel) { create(:hotel, city: "Lyon", active: true) }
      let!(:other_city_room) { create(:room, hotel: other_city_hotel, active: true) }

      subject { described_class.new(check_in: check_in, check_out: check_out, city: "Paris") }

      it "filters by city" do
        result = subject.call
        expect(result).to include(available_room)
        expect(result).not_to include(other_city_room)
      end
    end

    context "with guests filter" do
      let!(:small_room) { create(:room, hotel: hotel, capacity: 1, active: true) }
      let!(:large_room) { create(:room, hotel: hotel, capacity: 4, active: true) }

      subject { described_class.new(check_in: check_in, check_out: check_out, guests: 3) }

      it "filters by capacity" do
        result = subject.call
        expect(result).not_to include(small_room)
        expect(result).to include(large_room)
      end
    end

    context "with room_type filter" do
      let!(:single_room) { create(:room, :single, hotel: hotel, active: true) }
      let!(:suite_room) { create(:room, :suite, hotel: hotel, active: true) }

      subject { described_class.new(check_in: check_in, check_out: check_out, room_type: "suite") }

      it "filters by room type" do
        result = subject.call
        expect(result).not_to include(single_room)
        expect(result).to include(suite_room)
      end
    end

    context "with price range filter" do
      let!(:cheap_room) { create(:room, hotel: hotel, price_per_night: 50, active: true) }
      let!(:expensive_room) { create(:room, hotel: hotel, price_per_night: 500, active: true) }

      subject { described_class.new(check_in: check_in, check_out: check_out, min_price: 100, max_price: 200) }

      it "filters by price range" do
        result = subject.call
        expect(result).not_to include(cheap_room)
        expect(result).not_to include(expensive_room)
        expect(result).to include(available_room) # has default price around 100-200
      end
    end
  end
end
