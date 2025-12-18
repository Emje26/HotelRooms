# frozen_string_literal: true

require "rails_helper"

RSpec.describe Bookings::Creator, type: :service do
  let(:user) { create(:user) }
  let(:hotel) { create(:hotel) }
  let(:room) { create(:room, hotel: hotel, price_per_night: 100, active: true) }
  let(:check_in) { Date.tomorrow }
  let(:check_out) { check_in + 3.days }
  let(:guests_count) { 2 }

  subject do
    described_class.new(
      user: user,
      room: room,
      check_in: check_in,
      check_out: check_out,
      guests_count: guests_count
    )
  end

  describe "#call" do
    context "when the room is available" do
      it "creates a booking" do
        expect { subject.call }.to change(Booking, :count).by(1)
      end

      it "returns a success result" do
        result = subject.call
        expect(result.success?).to be true
      end

      it "returns the created booking" do
        result = subject.call
        expect(result.booking).to be_a(Booking)
        expect(result.booking).to be_persisted
      end

      it "sets the correct attributes" do
        result = subject.call
        booking = result.booking

        expect(booking.user).to eq(user)
        expect(booking.room).to eq(room)
        expect(booking.check_in).to eq(check_in)
        expect(booking.check_out).to eq(check_out)
        expect(booking.guests_count).to eq(guests_count)
      end

      it "calculates the total price" do
        result = subject.call
        # 3 nights * 100 + 10% tax = 330
        expect(result.booking.total_price).to eq(330)
      end

      it "generates a confirmation number" do
        result = subject.call
        expect(result.booking.confirmation_number).to be_present
      end

      it "sets status to pending" do
        result = subject.call
        expect(result.booking.status).to eq("pending")
      end
    end

    context "when the room is not available" do
      before do
        create(:booking, :confirmed, room: room, user: create(:user), check_in: check_in, check_out: check_out)
      end

      it "does not create a booking" do
        expect { subject.call }.not_to change(Booking, :count)
      end

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end

      it "includes an error message" do
        result = subject.call
        expect(result.errors).to include(/not available/)
      end
    end

    context "when check_in is in the past" do
      let(:check_in) { Date.yesterday }

      it "does not create a booking" do
        expect { subject.call }.not_to change(Booking, :count)
      end

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end
    end

    context "when check_out is before check_in" do
      let(:check_out) { check_in - 1.day }

      it "does not create a booking" do
        expect { subject.call }.not_to change(Booking, :count)
      end

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end
    end

    context "when guests_count exceeds room capacity" do
      let(:guests_count) { room.capacity + 1 }

      it "does not create a booking" do
        expect { subject.call }.not_to change(Booking, :count)
      end

      it "returns a failure result with appropriate error" do
        result = subject.call
        expect(result.success?).to be false
        expect(result.errors).to include(/capacity/)
      end
    end
  end
end
