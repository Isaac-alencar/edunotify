require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:one)
    sign_in @user, scope: :user
  end

  test "should get edit" do
    get edit_profile_path
    assert_response :success
  end

  test "should update profile and mark as completed" do
    patch profile_path, params: {
      profile: { name: "Jane", kind: :institution }
    }

    assert_redirected_to root_path
    assert @user.reload.profile.completed
  end
end
