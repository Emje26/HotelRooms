class Hotel < ApplicationRecord
  include Sluggable

  # Associations
  has_many :rooms, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :bookings, through: :rooms
  has_one_attached :cover_image
  has_many_attached :images

  # Validations
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :address, presence: true
  validates :city, presence: true
  validates :country, presence: true
  validates :stars, inclusion: { in: 1..5 }
  validates :slug, presence: true, uniqueness: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_city, ->(city) { where("city ILIKE ?", "%#{city}%") if city.present? }
  scope :by_stars, ->(stars) { where(stars: stars) if stars.present? }
  scope :with_available_rooms, -> { joins(:rooms).where(rooms: { active: true }).distinct }

  # Instance methods
  def average_rating
    reviews.average(:rating)&.round(1) || 0
  end

  def reviews_count
    reviews.count
  end

  def cheapest_room_price
    rooms.active.minimum(:price_per_night)
  end

  def location
    "#{city}, #{country}"
  end

  def to_param
    slug
  end

  private

  def slug_source
    name
  end
end
