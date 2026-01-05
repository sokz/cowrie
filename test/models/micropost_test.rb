require "test_helper"

class MicropostTest < ActiveSupport::TestCase
  test "content should not be longer than 300 characters" do
    micropost = Micropost.new(content: "a" * 301)
    assert_not micropost.valid?
  end

  test "content should be valid with 300 characters" do
    micropost = Micropost.new(content: "a" * 300)
    assert micropost.valid?
  end
end
