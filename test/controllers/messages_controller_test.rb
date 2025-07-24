require "test_helper"

class MessagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @user.profile.completed = true
    @user.save

    sign_in @user, scope: :user

    @category = categories(:exam_notices)
  end

  test "new renders the form to create a message" do
    get new_message_path
    assert_response :success
  end

  test "should create message with valid params" do
    assert_difference("Message.count", 1) do
      post messages_path, params: {
        message: { title: "Hello", content: "World", category_id: @category.id, links: "http://example.com" }
      }
    end

    assert_redirected_to root_path
  end

  test "should not create message without title" do
    assert_no_difference("Message.count") do
      post messages_path, params: { message: { content: "World", category_id: @category.id } }
    end
  end

  test "should not create message without content" do
    assert_no_difference("Message.count") do
      post messages_path, params: { message: { title: "World", category_id: @category.id } }
    end
  end
end
