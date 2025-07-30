class Message < ApplicationRecord
  belongs_to :category

  validates :title, :content, :category_id, presence: true

  scope :ordered, -> { includes(:category).order(created_at: :desc) }
  scope :subscribed, ->(subs) { includes(:category).where(category: subs) }

  after_create_commit -> { broadcast_to_subscribed_categories }

  private

  def broadcast_to_subscribed_categories
    broadcast_prepend_to(
      "category_#{category.id}_messages",
      target: "messages",
      partial: "messages/message",
      locals: { message: self }
    )

    broadcast_prepend_to(
      "messages",
      target: "messages",
      partial: "messages/message",
      locals: { message: self }
    )
  end
end
