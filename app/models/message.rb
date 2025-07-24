class Message < ApplicationRecord
  belongs_to :category

  validates :title, :content, :category_id, presence: true

  scope :ordered, -> { includes(:category).order(created_at: :desc) }
end
