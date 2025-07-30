class Current < ActiveSupport::CurrentAttributes
  attribute :profile, :user

  resets { Time.zone = nil }

  def user=(user)
    super
    self.profile = user.profile
    Time.zone    = user.time_zone if user.respond_to?(:time_zone)
  end

  def institution?
    self.profile&.institution?
  end
end
