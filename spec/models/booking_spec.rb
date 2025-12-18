# frozen_string_literal: true

require "rails_helper"

RSpec.describe Booking, type: :model do
  describe "associations" do
    it { should belong_to(:user) }
    it { should belong_to(:room) }
  end

  describe "validations" do
    it { should validate_presence_of(:check_in) }
    it { should validate_presence_of(:check_out) }
    it { should validate_presence_of(:guests_count) }
    it { should validate_numericality_of(:guests_count).is_greater_than(0) }
  end

  describe "enums" do
    it { should define_enum_for(:status).with_values(pending: 0, confirmed: 1, cancelled: 2, completed: 3) }
  end

  describe "scopes" do
    describe ".upcoming" do
      it "returns future bookings" do
        upcoming = create(:booking, check_in: Date.tomorrow, check_out: Date.tomorrow + 2)
        past = create(:booking, :past)

        expect(Booking.upcoming).to include(upcoming)
        expect(Booking.upcoming).not_to include(past)
      end
    end

    describe ".confirmed_or_pending" do
      it "returns confirmed and pending bookings" do
        pending_booking = create(:booking, :pending)
        confirmed_booking = create(:booking, :confirmed)
        cancelled_booking = create(:booking, :cancelled)

        result = Booking.confirmed_or_pending
        expect(result).to include(pending_booking, confirmed_booking)
        expect(result).not_to include(cancelled_booking)
      end
    end
  end

  describe "#nights" do
    it "calculates the number of nights" do
      booking = build(:booking, check_in: Date.tomorrow, check_out: Date.tomorrow + 5)
      expect(booking.nights).to eq(5)
    end
  end

  describe "#can_cancel?" do
    it "returns true for pending bookings in the future" do
      booking = build(:booking, status: :pending, check_in: Date.tomorrow)
      expect(booking.can_cancel?).to be true
    end

    it "returns true for confirmed bookings in the future" do
      booking = build(:booking, status: :confirmed, check_in: Date.tomorrow)
      expect(booking.can_cancel?).to be true
    end

    it "returns false for cancelled bookings" do
      booking = build(:booking, status: :cancelled)
      expect(booking.can_cancel?).to be false
    end

    it "returns false for past bookings" do
      booking = build(:booking, status: :confirmed, check_in: 1.day.ago)
      expect(booking.can_cancel?).to be false
    end
  end

  describe "confirmation number" do
    it "generates a unique confirmation number" do
      booking = create(:booking)
      expect(booking.confirmation_number).to be_present
      expect(booking.confirmation_number).to start_with("HR")
    end
  end
end
