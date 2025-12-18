# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Authentication", type: :request do
  describe "GET /login" do
    it "returns a successful response" do
      get login_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /login" do
    let(:user) { create(:user, password: "password123") }

    context "with valid credentials" do
      it "logs in the user" do
        post login_path, params: { email: user.email, password: "password123" }
        expect(response).to redirect_to(root_path)
        expect(session[:user_id]).to eq(user.id)
      end
    end

    context "with invalid credentials" do
      it "does not log in the user" do
        post login_path, params: { email: user.email, password: "wrongpassword" }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(session[:user_id]).to be_nil
      end
    end
  end

  describe "DELETE /logout" do
    let(:user) { create(:user) }

    before { sign_in(user) }

    it "logs out the user" do
      delete logout_path
      expect(response).to redirect_to(root_path)
      expect(session[:user_id]).to be_nil
    end
  end

  describe "GET /signup" do
    it "returns a successful response" do
      get signup_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /signup" do
    let(:valid_params) do
      {
        user: {
          email: "newuser@example.com",
          password: "password123",
          password_confirmation: "password123",
          first_name: "John",
          last_name: "Doe"
        }
      }
    end

    context "with valid params" do
      it "creates a new user" do
        expect {
          post signup_path, params: valid_params
        }.to change(User, :count).by(1)
      end

      it "logs in the user" do
        post signup_path, params: valid_params
        expect(session[:user_id]).to be_present
      end

      it "redirects to root" do
        post signup_path, params: valid_params
        expect(response).to redirect_to(root_path)
      end
    end

    context "with invalid params" do
      let(:invalid_params) do
        {
          user: {
            email: "invalid",
            password: "123",
            first_name: "",
            last_name: ""
          }
        }
      end

      it "does not create a user" do
        expect {
          post signup_path, params: invalid_params
        }.not_to change(User, :count)
      end

      it "returns unprocessable entity" do
        post signup_path, params: invalid_params
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end
end
