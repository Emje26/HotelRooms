# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_12_18_100000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pgcrypto"
  enable_extension "plpgsql"

  create_table "active_storage_attachments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.uuid "record_id", null: false
    t.uuid "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "amenities", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "icon"
    t.string "category"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_amenities_on_category"
    t.index ["name"], name: "index_amenities_on_name", unique: true
  end

  create_table "bookings", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "user_id", null: false
    t.uuid "room_id", null: false
    t.date "check_in", null: false
    t.date "check_out", null: false
    t.integer "guests_count", default: 1, null: false
    t.decimal "total_price", precision: 10, scale: 2, null: false
    t.integer "status", default: 0, null: false
    t.text "special_requests"
    t.string "confirmation_number", null: false
    t.datetime "cancelled_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email"
    t.index ["check_in"], name: "index_bookings_on_check_in"
    t.index ["check_out"], name: "index_bookings_on_check_out"
    t.index ["confirmation_number"], name: "index_bookings_on_confirmation_number", unique: true
    t.index ["room_id", "check_in", "check_out"], name: "index_bookings_on_room_id_and_check_in_and_check_out"
    t.index ["room_id"], name: "index_bookings_on_room_id"
    t.index ["status"], name: "index_bookings_on_status"
    t.index ["user_id"], name: "index_bookings_on_user_id"
  end

  create_table "hotels", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "address", null: false
    t.string "city", null: false
    t.string "country", default: "France", null: false
    t.string "postal_code"
    t.decimal "latitude", precision: 10, scale: 8
    t.decimal "longitude", precision: 11, scale: 8
    t.integer "stars", default: 3
    t.string "slug", null: false
    t.string "phone"
    t.string "email"
    t.time "check_in_time", default: "2000-01-01 14:00:00"
    t.time "check_out_time", default: "2000-01-01 11:00:00"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_hotels_on_active"
    t.index ["city"], name: "index_hotels_on_city"
    t.index ["country"], name: "index_hotels_on_country"
    t.index ["latitude", "longitude"], name: "index_hotels_on_latitude_and_longitude"
    t.index ["slug"], name: "index_hotels_on_slug", unique: true
    t.index ["stars"], name: "index_hotels_on_stars"
  end

  create_table "reviews", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "user_id", null: false
    t.uuid "hotel_id", null: false
    t.integer "rating", null: false
    t.string "title"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hotel_id"], name: "index_reviews_on_hotel_id"
    t.index ["rating"], name: "index_reviews_on_rating"
    t.index ["user_id", "hotel_id"], name: "index_reviews_on_user_id_and_hotel_id", unique: true
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "room_amenities", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "room_id", null: false
    t.uuid "amenity_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["amenity_id"], name: "index_room_amenities_on_amenity_id"
    t.index ["room_id", "amenity_id"], name: "index_room_amenities_on_room_id_and_amenity_id", unique: true
    t.index ["room_id"], name: "index_room_amenities_on_room_id"
  end

  create_table "rooms", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "hotel_id", null: false
    t.string "name", null: false
    t.integer "room_type", default: 0, null: false
    t.integer "capacity", default: 2, null: false
    t.decimal "price_per_night", precision: 10, scale: 2, null: false
    t.text "description"
    t.integer "floor"
    t.string "room_number"
    t.integer "size_sqm"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "available_from_day", default: 1, comment: "Jour du mois à partir duquel la chambre est disponible"
    t.integer "available_to_day", default: 31, comment: "Jour du mois jusqu'auquel la chambre est disponible"
    t.index ["active"], name: "index_rooms_on_active"
    t.index ["available_from_day", "available_to_day"], name: "index_rooms_on_available_from_day_and_available_to_day"
    t.index ["capacity"], name: "index_rooms_on_capacity"
    t.index ["hotel_id", "room_number"], name: "index_rooms_on_hotel_id_and_room_number", unique: true
    t.index ["hotel_id"], name: "index_rooms_on_hotel_id"
    t.index ["price_per_night"], name: "index_rooms_on_price_per_night"
    t.index ["room_type"], name: "index_rooms_on_room_type"
  end

  create_table "users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "phone"
    t.integer "role", default: 0, null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "bookings", "rooms"
  add_foreign_key "bookings", "users"
  add_foreign_key "reviews", "hotels"
  add_foreign_key "reviews", "users"
  add_foreign_key "room_amenities", "amenities"
  add_foreign_key "room_amenities", "rooms"
  add_foreign_key "rooms", "hotels"
end
