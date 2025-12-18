class Booking < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :room
  has_one :hotel, through: :room

  # Enums
  enum status: { pending: 0, confirmed: 1, cancelled: 2, completed: 3 }

  # Validations
  validates :check_in, presence: true
  validates :check_out, presence: true
  validates :guests_count, presence: true, numericality: { greater_than: 0 }
  validates :total_price, presence: true, numericality: { greater_than: 0 }
  validates :confirmation_number, presence: true, uniqueness: true
  validate :check_out_after_check_in
  validate :check_in_not_in_past, on: :create
  validate :guests_count_within_capacity
  validate :room_available, on: :create

  # Callbacks
  before_validation :generate_confirmation_number, on: :create
  before_validation :calculate_total_price, on: :create

  # Scopes
  scope :upcoming, -> { where("check_in >= ?", Date.current) }
  scope :past, -> { where("check_out < ?", Date.current) }
  scope :current, -> { where("check_in <= ? AND check_out >= ?", Date.current, Date.current) }
  scope :confirmed_or_pending, -> { where(status: [:pending, :confirmed]) }
  scope :overlapping, ->(check_in, check_out) {
    where("check_in < ? AND check_out > ?", check_out, check_in)
  }

  # Instance methods
  def nights
    (check_out - check_in).to_i
  end

  def can_cancel?
    (pending? || confirmed?) && check_in > Date.current
  end

  def cancel!
    return false unless can_cancel?

    update!(status: :cancelled, cancelled_at: Time.current)
  end

  def complete!
    update!(status: :completed) if confirmed? && check_out <= Date.current
  end

  private

  def generate_confirmation_number
    self.confirmation_number ||= "HR#{SecureRandom.hex(4).upcase}"
  end

  def calculate_total_price
    return if total_price.present? || room.blank? || check_in.blank? || check_out.blank?

    self.total_price = room.price_for_nights(nights)
  end

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?

    if check_out <= check_in
      errors.add(:check_out, "doit être après la date d'arrivée")
    end
  end

  def check_in_not_in_past
    return if check_in.blank?

    if check_in < Date.current
      errors.add(:check_in, "ne peut pas être dans le passé")
    end
  end

  def guests_count_within_capacity
    return if guests_count.blank? || room.blank?

    if guests_count > room.capacity
      errors.add(:guests_count, "dépasse la capacité de la chambre (#{room.capacity})")
    end
  end

  def room_available
    return if room.blank? || check_in.blank? || check_out.blank?

    unless room.available?(check_in, check_out)
      errors.add(:base, "Cette chambre n'est pas disponible pour ces dates")
    end
  end
end
