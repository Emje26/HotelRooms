# frozen_string_literal: true

require "rails_helper"

RSpec.describe Review, type: :model do
  describe "associations" do
    it { should belong_to(:user) }
    it { should belong_to(:hotel) }
  end

  describe "validations" do
    subject { build(:review) }

    it { should validate_presence_of(:rating) }
    it { should validate_presence_of(:content) }
    it { should validate_inclusion_of(:rating).in_range(1..5) }
    it { should validate_length_of(:content).is_at_least(10).is_at_most(1000) }
    it { should validate_uniqueness_of(:user_id).scoped_to(:hotel_id).with_message("a déjà laissé un avis pour cet hôtel") }
  end

  describe "scopes" do
    describe ".recent" do
      it "orders reviews by creation date descending" do
        old_review = create(:review, created_at: 2.days.ago)
        new_review = create(:review, created_at: 1.day.ago)

        expect(Review.recent.first).to eq(new_review)
      end
    end
  end
end
