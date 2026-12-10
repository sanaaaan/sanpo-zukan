class GachaLog < ApplicationRecord
  belongs_to :user
  belongs_to :gacha_item

  validates :draw_date, presence: true, uniqueness: { scope: :user_id }
end
