class Message < ApplicationRecord
  belongs_to :category

  validates :title, :content, :category_id, presence: true

  scope :ordered, -> { includes(:category).order(created_at: :desc) }

  after_create_commit -> { broadcast_prepend_to "messages" }
end
