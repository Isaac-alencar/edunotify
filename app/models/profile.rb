class Profile < ApplicationRecord
  belongs_to :user
  has_many :subscriptions, dependent: :destroy
  has_many :categories, through: :subscriptions

  enum :kind, [ :institution, :student ]
end
