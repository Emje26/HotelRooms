# frozen_string_literal: true

FactoryBot.define do
  factory :hotel do
    sequence(:name) { |n| "Hotel #{n}" }
    description { Faker::Lorem.paragraph }
    address { Faker::Address.street_address }
    city { Faker::Address.city }
    country { "France" }
    postal_code { Faker::Address.zip_code }
    stars { rand(1..5) }
    latitude { Faker::Address.latitude }
    longitude { Faker::Address.longitude }
    phone { Faker::PhoneNumber.phone_number }
    email { Faker::Internet.email }
    active { true }

    trait :inactive do
      active { false }
    end

    trait :with_rooms do
      after(:create) do |hotel|
        create_list(:room, 3, hotel: hotel)
      end
    end
  end
end
