# frozen_string_literal: true

require "rails_helper"

RSpec.describe Room, type: :model do
  describe "associations" do
    it { should belong_to(:hotel) }
    it { should have_many(:bookings) }
    it { should have_many(:room_amenities).dependent(:destroy) }
    it { should have_many(:amenities).through(:room_amenities) }
  end

  describe "validations" do
    subject { build(:room) }

    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:room_type) }
    it { should validate_presence_of(:capacity) }
    it { should validate_presence_of(:price_per_night) }
    it { should validate_numericality_of(:capacity).is_greater_than(0) }
    it { should validate_numericality_of(:price_per_night).is_greater_than(0) }
  end

  describe "enums" do
    it { should define_enum_for(:room_type).with_values(single: 0, double: 1, twin: 2, suite: 3, family: 4) }
  end

  describe "scopes" do
    describe ".active" do
      it "returns only active rooms" do
        active_room = create(:room, active: true)
        inactive_room = create(:room, active: false)

        expect(Room.active).to include(active_room)
        expect(Room.active).not_to include(inactive_room)
      end
    end

    describe ".by_capacity" do
      it "returns rooms with capacity >= given value" do
        small_room = create(:room, capacity: 1)
        large_room = create(:room, capacity: 4)

        expect(Room.by_capacity(2)).to include(large_room)
        expect(Room.by_capacity(2)).not_to include(small_room)
      end
    end
  end

  describe "#available?" do
    let(:room) { create(:room) }
    let(:check_in) { Date.tomorrow }
    let(:check_out) { check_in + 3.days }

    context "when there are no bookings" do
      it "returns true" do
        expect(room.available?(check_in, check_out)).to be true
      end
    end

    context "when there is an overlapping booking" do
      before do
        user = create(:user)
        create(:booking, :confirmed, room: room, user: user, check_in: check_in, check_out: check_out)
      end

      it "returns false" do
        expect(room.available?(check_in, check_out)).to be false
      end
    end

    context "when the room is inactive" do
      before { room.update!(active: false) }

      it "returns false" do
        expect(room.available?(check_in, check_out)).to be false
      end
    end
  end

  describe "#price_for_nights" do
    it "calculates the total price" do
      room = build(:room, price_per_night: 100)
      expect(room.price_for_nights(3)).to eq(300)
    end
  end
end
