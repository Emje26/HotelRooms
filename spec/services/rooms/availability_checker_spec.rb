# frozen_string_literal: true

require "rails_helper"

RSpec.describe Rooms::AvailabilityChecker, type: :service do
  let(:hotel) { create(:hotel) }
  let(:room) { create(:room, hotel: hotel, active: true) }
  let(:check_in) { Date.tomorrow }
  let(:check_out) { check_in + 3.days }
  let(:user) { create(:user) }

  subject { described_class.new(room: room, check_in: check_in, check_out: check_out) }

  describe "#call" do
    context "when the room is available" do
      it "returns true" do
        expect(subject.call).to be true
      end
    end

    context "when the room is inactive" do
      before { room.update!(active: false) }

      it "returns false" do
        expect(subject.call).to be false
      end
    end

    context "when there is an overlapping confirmed booking" do
      before do
        create(:booking, :confirmed, room: room, user: user, check_in: check_in, check_out: check_out)
      end

      it "returns false" do
        expect(subject.call).to be false
      end
    end

    context "when there is an overlapping pending booking" do
      before do
        create(:booking, :pending, room: room, user: user, check_in: check_in, check_out: check_out)
      end

      it "returns false" do
        expect(subject.call).to be false
      end
    end

    context "when there is a cancelled booking in the same period" do
      before do
        create(:booking, :cancelled, room: room, user: user, check_in: check_in, check_out: check_out)
      end

      it "returns true" do
        expect(subject.call).to be true
      end
    end

    context "when there is a booking that ends before check_in" do
      before do
        create(:booking, :confirmed, room: room, user: user, check_in: check_in - 5, check_out: check_in)
      end

      it "returns true" do
        expect(subject.call).to be true
      end
    end

    context "when there is a booking that starts after check_out" do
      before do
        create(:booking, :confirmed, room: room, user: user, check_in: check_out, check_out: check_out + 3)
      end

      it "returns true" do
        expect(subject.call).to be true
      end
    end
  end
end
