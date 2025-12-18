# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Bookings", type: :request do
  let(:user) { create(:user) }
  let(:hotel) { create(:hotel) }
  let(:room) { create(:room, hotel: hotel) }

  describe "GET /bookings" do
    context "when not logged in" do
      it "redirects to login" do
        get bookings_path
        expect(response).to redirect_to(login_path)
      end
    end

    context "when logged in" do
      before { sign_in(user) }

      it "returns a successful response" do
        get bookings_path
        expect(response).to have_http_status(:success)
      end

      it "displays user bookings" do
        booking = create(:booking, user: user, room: room)
        other_user_booking = create(:booking, room: room)

        get bookings_path

        expect(response.body).to include(booking.confirmation_number)
        expect(response.body).not_to include(other_user_booking.confirmation_number)
      end
    end
  end

  describe "GET /bookings/:id" do
    let(:booking) { create(:booking, user: user, room: room) }

    context "when not logged in" do
      it "redirects to login" do
        get booking_path(booking)
        expect(response).to redirect_to(login_path)
      end
    end

    context "when logged in" do
      before { sign_in(user) }

      it "returns a successful response" do
        get booking_path(booking)
        expect(response).to have_http_status(:success)
      end

      it "shows the booking details" do
        get booking_path(booking)
        expect(response.body).to include(booking.confirmation_number)
      end
    end

    context "when accessing another user's booking" do
      let(:other_user) { create(:user) }

      before { sign_in(other_user) }

      it "returns not found" do
        expect { get booking_path(booking) }.to raise_error(ActiveRecord::RecordNotFound)
      end
    end
  end

  describe "POST /bookings" do
    let(:valid_params) do
      {
        booking: {
          room_id: room.id,
          check_in: Date.tomorrow,
          check_out: Date.tomorrow + 3,
          guests_count: 2
        }
      }
    end

    context "when not logged in" do
      it "redirects to login" do
        post bookings_path, params: valid_params
        expect(response).to redirect_to(login_path)
      end
    end

    context "when logged in" do
      before { sign_in(user) }

      it "creates a new booking" do
        expect {
          post bookings_path, params: valid_params
        }.to change(Booking, :count).by(1)
      end

      it "redirects to the booking" do
        post bookings_path, params: valid_params
        expect(response).to redirect_to(booking_path(Booking.last))
      end

      context "with invalid params" do
        let(:invalid_params) do
          {
            booking: {
              room_id: room.id,
              check_in: Date.yesterday,
              check_out: Date.tomorrow,
              guests_count: 2
            }
          }
        end

        it "does not create a booking" do
          expect {
            post bookings_path, params: invalid_params
          }.not_to change(Booking, :count)
        end
      end
    end
  end

  describe "PATCH /bookings/:id/cancel" do
    let(:booking) { create(:booking, :confirmed, user: user, room: room, check_in: Date.tomorrow, check_out: Date.tomorrow + 2) }

    context "when not logged in" do
      it "redirects to login" do
        patch cancel_booking_path(booking)
        expect(response).to redirect_to(login_path)
      end
    end

    context "when logged in" do
      before { sign_in(user) }

      it "cancels the booking" do
        patch cancel_booking_path(booking)
        expect(booking.reload.status).to eq("cancelled")
      end

      it "redirects to bookings" do
        patch cancel_booking_path(booking)
        expect(response).to redirect_to(bookings_path)
      end
    end
  end
end
