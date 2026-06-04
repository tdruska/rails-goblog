class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true

  scope :draft, -> { where(published_at: nil) }
  scope :published, -> { where("published_at <= ?", Time.new) }
  scope :scheduled, -> { where("published_at > ?", Time.new) }
end
