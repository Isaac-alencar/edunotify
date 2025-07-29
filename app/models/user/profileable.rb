module User::Profileable
  extend ActiveSupport::Concern

  included do
    has_one :profile, dependent: :destroy
    delegate :name, :kind, to: :profile, allow_nil: true

    after_create_commit :ensure_profile!

    def current_profile
      profile
    end

    def profile_completed?
      profile&.completed?
    end

    private

    def ensure_profile!
      create_profile! unless profile
    end
  end
end
