class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true

  scope :sorted, -> { order published_at: :asc, updated_at: :asc }
  scope :draft, -> { where published_at: nil }
  scope :published, -> { where "published_at <= ?", Time.new }
  scope :scheduled, -> { where "published_at > ?", Time.new }

  def draft?
    published_at.nil?
  end

  def published?
    published_at? && published_at <= Time.new
  end

  def scheduled?
    published_at? && published_at > Time.new
  end
end
