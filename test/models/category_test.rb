require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "slug is auto-generated before save if blank" do
    category = Category.create!(name: "My Cool Category", slug: "")
    assert_equal "my-cool-category", category.slug
  end

  test "slug is not overwritten if already present" do
    category = Category.create!(name: "Something", slug: "custom-slug")
    assert_equal "custom-slug", category.slug
  end
end
