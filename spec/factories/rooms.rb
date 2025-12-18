# frozen_string_literal: true

FactoryBot.define do
  factory :room do
    hotel
    sequence(:name) { |n| "Room #{n}" }
    room_type { :double }
    capacity { 2 }
    price_per_night { rand(50..300).to_d }
    description { Faker::Lorem.paragraph }
    floor { rand(1..10) }
    sequence(:room_number) { |n| "#{rand(1..5)}#{format('%02d', n)}" }
    size_sqm { rand(20..50) }
    active { true }

    trait :single do
      room_type { :single }
      capacity { 1 }
    end

    trait :suite do
      room_type { :suite }
      capacity { 2 }
      price_per_night { rand(200..500).to_d }
    end

    trait :family do
      room_type { :family }
      capacity { 4 }
    end

    trait :inactive do
      active { false }
    end
  end
end
