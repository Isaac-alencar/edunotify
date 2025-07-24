class Category < ApplicationRecord
  before_save :generate_slug, if: -> { slug.blank? }

  def generate_slug
    self.slug = name.parameterize
  end
end
