module Message::Filterable
  extend ActiveSupport::Concern

  included do
    scope :ordered, -> { includes(:category).order(created_at: :desc) }
    scope :subscribed, ->(subs) { includes(:category).where(category: subs) }

    # TODO: marge this filters with subscribed scope
    scope :filter_by_category, ->(category_id) { where(category_id: category_id) } # Filter applyed on subscribed categories
    scope :filter_by_date, ->(start_date, end_date) { where(created_at: start_date..end_date) } # Filter applyed on subscribed categories
  end
end
