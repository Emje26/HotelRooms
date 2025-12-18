module Rooms
  class SearchService
    def initialize(params = {})
      @city = params[:city]
      @check_in = params[:check_in]
      @check_out = params[:check_out]
      @guests = params[:guests].to_i
      @min_price = params[:min_price]
      @max_price = params[:max_price]
      @room_type = params[:room_type]
      @amenity_ids = params[:amenity_ids]
      @stars = params[:stars]
    end

    def call
      rooms = Room.active.includes(:hotel, :amenities, images_attachments: :blob)

      rooms = filter_by_hotel_city(rooms)
      rooms = filter_by_hotel_stars(rooms)
      rooms = filter_by_capacity(rooms)
      rooms = filter_by_price(rooms)
      rooms = filter_by_type(rooms)
      rooms = filter_by_amenities(rooms)
      rooms = filter_by_availability(rooms)

      rooms.order(:price_per_night)
    end

    private

    def filter_by_hotel_city(rooms)
      return rooms if @city.blank?

      rooms.joins(:hotel).where("hotels.city ILIKE ?", "%#{@city}%")
    end

    def filter_by_hotel_stars(rooms)
      return rooms if @stars.blank?

      rooms.joins(:hotel).where(hotels: { stars: @stars })
    end

    def filter_by_capacity(rooms)
      return rooms if @guests.zero?

      rooms.where("capacity >= ?", @guests)
    end

    def filter_by_price(rooms)
      return rooms if @min_price.blank? && @max_price.blank?

      rooms.by_price_range(@min_price, @max_price)
    end

    def filter_by_type(rooms)
      return rooms if @room_type.blank?

      rooms.by_type(@room_type)
    end

    def filter_by_amenities(rooms)
      return rooms if @amenity_ids.blank?

      rooms.with_amenities(@amenity_ids)
    end

    def filter_by_availability(rooms)
      return rooms if @check_in.blank? || @check_out.blank?

      check_in = @check_in.is_a?(String) ? Date.parse(@check_in) : @check_in
      check_out = @check_out.is_a?(String) ? Date.parse(@check_out) : @check_out

      # Get IDs of rooms with conflicting bookings
      unavailable_room_ids = Booking.confirmed_or_pending
                                    .overlapping(check_in, check_out)
                                    .pluck(:room_id)

      rooms.where.not(id: unavailable_room_ids)
    end
  end
end
