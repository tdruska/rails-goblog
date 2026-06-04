require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "published? returns true for a published post" do
    assert posts(:published).published?
  end

  test "published? returns false for non-published post" do
    refute posts(:draft).published? && posts(:scheduled).published?
  end

  test "draft? returns true for a draft post" do
    assert posts(:draft).draft?
  end

  test "draft? returns false for a non-draft post" do
    refute posts(:published).draft? && posts(:scheduled).draft?
  end

  test "scheduled? returns true for a scheduled post" do
    assert posts(:scheduled).scheduled?
  end

  test "scheduled? returns false for a non-scheduled post" do
    refute posts(:published).scheduled? && posts(:draft).scheduled?
  end
end
