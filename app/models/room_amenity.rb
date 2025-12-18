class RoomAmenity < ApplicationRecord
  # Associations
  belongs_to :room
  belongs_to :amenity

  # Validations
  validates :room_id, uniqueness: { scope: :amenity_id }
end
