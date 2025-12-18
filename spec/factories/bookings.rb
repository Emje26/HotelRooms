# frozen_string_literal: true

FactoryBot.define do
  factory :booking do
    user
    room
    check_in { Date.tomorrow }
    check_out { Date.tomorrow + 3.days }
    guests_count { 2 }
    total_price { 300.00 }
    status { :pending }
    special_requests { nil }

    trait :confirmed do
      status { :confirmed }
    end

    trait :cancelled do
      status { :cancelled }
      cancelled_at { Time.current }
    end

    trait :completed do
      status { :completed }
      check_in { 1.week.ago }
      check_out { 4.days.ago }
    end

    trait :past do
      check_in { 1.week.ago }
      check_out { 4.days.ago }
    end
  end
end
