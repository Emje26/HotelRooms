# frozen_string_literal: true

require "rails_helper"

RSpec.describe RoomAmenity, type: :model do
  describe "associations" do
    it { should belong_to(:room) }
    it { should belong_to(:amenity) }
  end

  describe "validations" do
    subject { create(:room_amenity) }

    it { should validate_uniqueness_of(:room_id).scoped_to(:amenity_id) }
  end
end
