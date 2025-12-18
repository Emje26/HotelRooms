# frozen_string_literal: true

require "rails_helper"

RSpec.describe Bookings::CancellationService, type: :service do
  let(:user) { create(:user) }
  let(:hotel) { create(:hotel) }
  let(:room) { create(:room, hotel: hotel) }

  describe "#call" do
    context "when booking is pending" do
      let(:booking) { create(:booking, :pending, user: user, room: room, check_in: Date.tomorrow, check_out: Date.tomorrow + 2) }

      subject { described_class.new(booking: booking) }

      it "cancels the booking" do
        subject.call
        expect(booking.reload.status).to eq("cancelled")
      end

      it "returns a success result" do
        result = subject.call
        expect(result.success?).to be true
      end
    end

    context "when booking is confirmed" do
      let(:booking) { create(:booking, :confirmed, user: user, room: room, check_in: Date.tomorrow, check_out: Date.tomorrow + 2) }

      subject { described_class.new(booking: booking) }

      it "cancels the booking" do
        subject.call
        expect(booking.reload.status).to eq("cancelled")
      end

      it "returns a success result" do
        result = subject.call
        expect(result.success?).to be true
      end
    end

    context "when booking is already cancelled" do
      let(:booking) { create(:booking, :cancelled, user: user, room: room) }

      subject { described_class.new(booking: booking) }

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end

      it "includes an error message" do
        result = subject.call
        expect(result.errors).to include(/already cancelled/)
      end
    end

    context "when check_in has passed" do
      let(:booking) { create(:booking, :confirmed, user: user, room: room, check_in: 1.day.ago, check_out: Date.tomorrow) }

      subject { described_class.new(booking: booking) }

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end

      it "includes an error message about past bookings" do
        result = subject.call
        expect(result.errors).to include(/cannot be cancelled/)
      end
    end

    context "when booking is completed" do
      let(:booking) { create(:booking, :completed, user: user, room: room) }

      subject { described_class.new(booking: booking) }

      it "returns a failure result" do
        result = subject.call
        expect(result.success?).to be false
      end
    end
  end
end
