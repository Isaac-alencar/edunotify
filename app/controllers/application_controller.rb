class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :ensure_profile_completion, if: :user_signed_in?
  before_action :set_current_attributes

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  protected

  def after_sign_up_path_for(resource)
    edit_profile_path
  end

  private

  def set_current_attributes
    Current.user = current_user if current_user
  end

  def ensure_profile_completion
    return if current_user.profile_completed? || request.path == edit_profile_path

    redirect_to edit_profile_path, alert: "Please complete your profile first"
  end
end
