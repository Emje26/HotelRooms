class Amenity < ApplicationRecord
  # Associations
  has_many :room_amenities, dependent: :destroy
  has_many :rooms, through: :room_amenities

  # Validations
  validates :name, presence: true, uniqueness: true

  # Scopes
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :popular, -> { joins(:room_amenities).group(:id).order("COUNT(room_amenities.id) DESC") }
end
