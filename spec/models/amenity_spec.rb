# frozen_string_literal: true

require "rails_helper"

RSpec.describe Amenity, type: :model do
  describe "associations" do
    it { should have_many(:room_amenities).dependent(:destroy) }
    it { should have_many(:rooms).through(:room_amenities) }
  end

  describe "validations" do
    subject { build(:amenity) }

    it { should validate_presence_of(:name) }
    it { should validate_uniqueness_of(:name) }
  end
end
