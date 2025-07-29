class Category < ApplicationRecord
  has_many :subscriptions
  has_many :profiles, through: :subscriptions
  has_many :messages, dependent: :destroy

  before_save :generate_slug, if: -> { slug.blank? }

  def generate_slug
    self.slug = name.parameterize
  end
end
