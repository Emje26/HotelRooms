# frozen_string_literal: true

FactoryBot.define do
  factory :room_amenity do
    room
    amenity
  end
end
