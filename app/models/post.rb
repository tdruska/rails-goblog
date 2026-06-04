class Post < ApplicationRecord
  has_rich_text :content
  has_one_attached :cover_image

  validates :title, presence: true
  validates :content, presence: true

  scope :sorted, -> { order(arel_table[:published_at].desc.nulls_first).order(updated_at: :desc) }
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
