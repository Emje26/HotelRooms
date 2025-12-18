# frozen_string_literal: true

require "rails_helper"

RSpec.describe Rooms::PriceCalculator, type: :service do
  let(:hotel) { create(:hotel) }
  let(:room) { create(:room, hotel: hotel, price_per_night: 100) }
  let(:check_in) { Date.tomorrow }
  let(:check_out) { check_in + 3.days }

  subject { described_class.new(room: room, check_in: check_in, check_out: check_out) }

  describe "#call" do
    it "calculates the total price" do
      expect(subject.call).to eq(300) # 100 * 3 nights
    end
  end

  describe "#nights" do
    it "returns the number of nights" do
      expect(subject.nights).to eq(3)
    end

    context "when check_in equals check_out" do
      let(:check_out) { check_in }

      it "returns 0" do
        expect(subject.nights).to eq(0)
      end
    end
  end

  describe "#price_per_night" do
    it "returns the room's price per night" do
      expect(subject.price_per_night).to eq(100)
    end
  end

  describe "#subtotal" do
    it "returns the subtotal" do
      expect(subject.subtotal).to eq(300)
    end
  end

  describe "#taxes" do
    it "calculates taxes at 10%" do
      expect(subject.taxes).to eq(30)
    end
  end

  describe "#total" do
    it "returns subtotal plus taxes" do
      expect(subject.total).to eq(330)
    end
  end

  describe "#breakdown" do
    it "returns a hash with all pricing details" do
      breakdown = subject.breakdown

      expect(breakdown[:nights]).to eq(3)
      expect(breakdown[:price_per_night]).to eq(100)
      expect(breakdown[:subtotal]).to eq(300)
      expect(breakdown[:taxes]).to eq(30)
      expect(breakdown[:total]).to eq(330)
    end
  end
end
