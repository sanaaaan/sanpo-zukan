class Post < ApplicationRecord
  belongs_to :user
  belongs_to :gacha_log
  has_one_attached :image

  validates :image, presence: true
  validates :gacha_log_id, uniqueness: true
  validates :memo, length: { maximum: 100 }
end
