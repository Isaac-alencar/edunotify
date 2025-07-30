require "test_helper"

class MessageTest < ActiveSupport::TestCase
  def setup
    @category = categories(:announcement)
  end

  test "ordered scope returns messages in reverse creation order" do
    m1 = Message.create!(title: "First", content: "One", category: @category, created_at: 1.day.ago)
    m2 = Message.create!(title: "Second", content: "Two", category: @category, created_at: Time.current)

    assert_equal [ m2, m1 ], Message.ordered
  end

  test "subscribed scope filters by given categories" do
    other_category = Category.create!(name: "Other")
    m1 = Message.create!(title: "Yes", content: "Here", category: @category)

    Message.create!(title: "No", content: "There", category: other_category)

    assert_includes Message.subscribed([ @category ]), m1
    assert_equal 1, Message.subscribed([ @category ]).count
  end
end
