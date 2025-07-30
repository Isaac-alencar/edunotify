module User::Subscribable
  extend ActiveSupport::Concern

  included do
    has_many :subscriptions, through: :profile
    has_many :categories, through: :subscriptions

    def subscribed_category
      current_category&.id
    end

    private

    def current_category
      current_subscription&.category
    end

    def current_subscription
      subscriptions.last
    end
  end
end
