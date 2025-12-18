class Review < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :hotel

  # Validations
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :content, length: { maximum: 1000 }
  validates :title, length: { maximum: 100 }
  validates :user_id, uniqueness: { scope: :hotel_id, message: "a déjà laissé un avis pour cet hôtel" }

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) if rating.present? }
  scope :with_content, -> { where.not(content: [nil, ""]) }

  # Callbacks
  after_save :update_hotel_rating
  after_destroy :update_hotel_rating

  private

  def update_hotel_rating
    # Could trigger a background job to update cached rating
  end
end
