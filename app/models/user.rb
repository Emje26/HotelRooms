class User < ApplicationRecord
  has_secure_password

  # Associations
  has_many :bookings, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :booked_rooms, through: :bookings, source: :room

  # Enums
  enum role: { guest: 0, admin: 1 }

  # Validations
  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :last_name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || password.present? }
  validates :phone, format: { with: /\A\+?[\d\s-]+\z/ }, allow_blank: true

  # Callbacks
  before_save :downcase_email

  # Instance methods
  def full_name
    "#{first_name} #{last_name}"
  end

  def initials
    "#{first_name[0]}#{last_name[0]}".upcase
  end

  def generate_reset_password_token!
    self.reset_password_token = SecureRandom.urlsafe_base64
    self.reset_password_sent_at = Time.current
    save!
  end

  def reset_password_token_valid?
    reset_password_sent_at.present? && reset_password_sent_at > 2.hours.ago
  end

  def clear_reset_password_token!
    update!(reset_password_token: nil, reset_password_sent_at: nil)
  end

  private

  def downcase_email
    self.email = email.downcase
  end
end
