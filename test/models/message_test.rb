require "test_helper"

class MessageTest < ActiveSupport::TestCase
  def setup
    @category = categories(:announcement)
  end

  test "ordered scope returns messages in reverse creation order" do
    travel_to 2.hours.ago do
      @older = Message.create!(title: "Older", content: "Content", category: @category)
    end

    travel_to 1.hour.ago do
      @newer = Message.create!(title: "Newer", content: "Content", category: @category)
    end

    ordered = Message.where(id: [ @older.id, @newer.id ]).ordered
    assert_equal [ @newer, @older ], ordered.to_a
  end

  test "subscribed scope filters by given categories" do
    other_category = Category.create!(name: "Other")
    m1 = Message.create!(title: "Yes", content: "Here", category: @category)

    Message.create!(title: "No", content: "There", category: other_category)

    assert_includes Message.subscribed([ @category ]), m1
    assert_not_equal Message.all.count, Message.subscribed([ @category ]).count
  end

  test "search returns all messages when query is blank" do
    assert_equal Message.all.count, Message.search("").count
    assert_equal Message.all.count, Message.search("   ").count
    assert_equal Message.all.count, Message.search(nil).count
  end

  test "search finds messages by partial title match" do
    ruby_tutorial = messages(:ruby_tutorial)
    python_guide = messages(:python_guide)

    results = Message.search("Ruby")
    assert_includes results, ruby_tutorial
    assert_not_includes results, python_guide
  end

  test "search finds messages by content match" do
    ruby_tutorial = messages(:ruby_tutorial)
    python_guide = messages(:python_guide)

    results = Message.search("fundamentals")
    assert_includes results, ruby_tutorial
    assert_not_includes results, python_guide
  end

  test "search is case insensitive" do
    ruby_tutorial = messages(:ruby_tutorial)

    assert_includes Message.search("ruby"), ruby_tutorial
    assert_includes Message.search("RUBY"), ruby_tutorial
    assert_includes Message.search("RuBy"), ruby_tutorial
  end

  test "search handles multiple words with AND logic" do
    messages = messages(:ruby_tutorial, :ruby_exam)
    python_guide = messages(:python_guide)

    results = Message.search("Ruby programming")
    assert_equal messages, results
    assert_not_includes messages, python_guide
  end

  test "search finds words across title and content" do
    ruby_exam = messages(:ruby_exam)
    python_guide = messages(:python_guide)

    results = Message.search("Ruby examination")
    assert_includes results, ruby_exam
    assert_not_includes results, python_guide
  end

  test "search with no matches returns empty relation" do
    results = Message.search("NonExistentTerm")
    assert_equal [], results
  end
end
