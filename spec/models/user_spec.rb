# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  describe "associations" do
    it { should have_many(:bookings).dependent(:destroy) }
    it { should have_many(:reviews).dependent(:destroy) }
  end

  describe "validations" do
    subject { build(:user) }

    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email).case_insensitive }
    it { should validate_presence_of(:first_name) }
    it { should validate_presence_of(:last_name) }
    it { should validate_length_of(:first_name).is_at_least(2).is_at_most(50) }
    it { should validate_length_of(:last_name).is_at_least(2).is_at_most(50) }
  end

  describe "enums" do
    it { should define_enum_for(:role).with_values(guest: 0, admin: 1) }
  end

  describe "#full_name" do
    it "returns the full name" do
      user = build(:user, first_name: "John", last_name: "Doe")
      expect(user.full_name).to eq("John Doe")
    end
  end

  describe "#initials" do
    it "returns the initials" do
      user = build(:user, first_name: "John", last_name: "Doe")
      expect(user.initials).to eq("JD")
    end
  end

  describe "email normalization" do
    it "downcases the email before saving" do
      user = create(:user, email: "TEST@EXAMPLE.COM")
      expect(user.email).to eq("test@example.com")
    end
  end
end
