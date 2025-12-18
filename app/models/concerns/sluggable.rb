# Concern for generating URL-friendly slugs
module Sluggable
  extend ActiveSupport::Concern

  included do
    before_validation :generate_slug, on: :create
    before_validation :update_slug, on: :update, if: :slug_source_changed?
  end

  private

  def generate_slug
    return if slug.present?

    self.slug = create_unique_slug
  end

  def update_slug
    self.slug = create_unique_slug
  end

  def create_unique_slug
    base_slug = slug_source.to_s.parameterize
    slug_candidate = base_slug
    counter = 1

    while self.class.where(slug: slug_candidate).where.not(id: id).exists?
      slug_candidate = "#{base_slug}-#{counter}"
      counter += 1
    end

    slug_candidate
  end

  def slug_source_changed?
    respond_to?(:name_changed?) && name_changed?
  end

  # Override this method in model to specify slug source
  def slug_source
    raise NotImplementedError, "Subclasses must define slug_source"
  end
end
