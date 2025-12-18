# frozen_string_literal: true

FactoryBot.define do
  factory :review do
    user
    hotel
    rating { rand(1..5) }
    title { Faker::Lorem.sentence(word_count: 4) }
    content { Faker::Lorem.paragraph }
  end
end
