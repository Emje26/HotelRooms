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
    return 0 if reviews.empty?

    # Use loaded association if available to avoid N+1
    if reviews.loaded?
      (reviews.sum(&:rating).to_f / reviews.size).round(1)
    else
      reviews.average(:rating)&.round(1) || 0
    end
  end

  def reviews_count
    # Use loaded association if available to avoid N+1
    reviews.loaded? ? reviews.size : reviews.count
  end

  def cheapest_room_price
    # Use loaded association if available to avoid N+1
    if rooms.loaded?
      rooms.select(&:active?).map(&:price_per_night).min
    else
      rooms.active.minimum(:price_per_night)
    end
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
