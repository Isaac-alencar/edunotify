require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "creates profile after user is created" do
    user = User.create(email: "test@example.com", password: "password")
    assert user.profile.present?
  end

  test "delegates profile fields" do
    user = User.create(email: "test@example.com", password: "password")
    user.profile.update(name: "Jane", kind: :student)

    assert_equal "Jane", user.name
    assert_equal "student", user.kind
  end

  test "does not raise error when profile is nil" do
    user = User.new
    assert_nothing_raised { user.name }
  end

  test "returns current subscription's category" do
    category = Category.create!(name: "Updates")
    user = users(:one)

    user.profile.subscriptions.create!(category:)

    assert_equal category.id, user.subscribed_category
  end
end
