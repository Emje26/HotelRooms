class Room < ApplicationRecord
  # Associations
  belongs_to :hotel
  has_many :bookings, dependent: :restrict_with_error
  has_many :room_amenities, dependent: :destroy
  has_many :amenities, through: :room_amenities
  has_many_attached :images

  # Enums
  enum room_type: { single: 0, double: 1, twin: 2, suite: 3, family: 4 }

  # Validations
  validates :name, presence: true
  validates :room_type, presence: true
  validates :capacity, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 10 }
  validates :price_per_night, presence: true, numericality: { greater_than: 0 }
  validates :room_number, uniqueness: { scope: :hotel_id }, allow_blank: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_type, ->(type) { where(room_type: type) if type.present? }
  scope :by_capacity, ->(capacity) { where("capacity >= ?", capacity) if capacity.present? }
  scope :by_price_range, ->(min, max) {
    where("price_per_night >= ? AND price_per_night <= ?", min || 0, max || 10000)
  }
  scope :with_amenities, ->(amenity_ids) {
    joins(:amenities).where(amenities: { id: amenity_ids }).distinct if amenity_ids.present?
  }
  scope :available_between, ->(check_in, check_out) {
    where.not(
      id: Booking.confirmed_or_pending
                 .overlapping(check_in, check_out)
                 .select(:room_id)
    )
  }

  scope :by_availability_period, ->(check_in, check_out) {
    check_in_day = check_in.day if check_in.present?
    check_out_day = check_out.day if check_out.present?

    if check_in_day.present? && check_out_day.present?
      # Filtre par période de disponibilité du mois
      where("available_from_day <= ? AND available_to_day >= ?", check_in_day, check_out_day)
    else
      all
    end
  }

  # Instance methods
  def available?(check_in, check_out)
    return false if check_in.blank? || check_out.blank?
    return false unless active?

    !bookings.confirmed_or_pending.overlapping(check_in, check_out).exists?
  end

  def full_name
    "#{hotel.name} - #{name}"
  end

  def price_for_nights(nights)
    price_per_night * nights
  end
end
