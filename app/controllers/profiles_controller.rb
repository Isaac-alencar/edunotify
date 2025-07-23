class ProfilesController < ApplicationController
  skip_before_action :ensure_profile_completion, only: [ :edit, :update ]

  def edit
    @profile = current_user.current_profile
  end

  def update
    @profile = current_user.current_profile
    if @profile.update(profile_params.merge(completed: true))
      redirect_to root_path, notice: "Profile created successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.expect(profile: [ :name, :kind ])
  end
end
