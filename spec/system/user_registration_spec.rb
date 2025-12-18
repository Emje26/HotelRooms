# frozen_string_literal: true

require "rails_helper"

RSpec.describe "User Registration", type: :system do
  before do
    driven_by(:rack_test)
  end

  it "allows a user to sign up" do
    visit signup_path

    fill_in "Prénom", with: "John"
    fill_in "Nom", with: "Doe"
    fill_in "Email", with: "john.doe@example.com"
    fill_in "Mot de passe", with: "password123"
    fill_in "Confirmation du mot de passe", with: "password123"

    click_button "S'inscrire"

    expect(page).to have_content("Bienvenue")
    expect(User.last.email).to eq("john.doe@example.com")
  end

  it "shows errors with invalid data" do
    visit signup_path

    click_button "S'inscrire"

    expect(page).to have_content("Email")
    expect(User.count).to eq(0)
  end
end
