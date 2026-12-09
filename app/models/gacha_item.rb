class GachaItem < ApplicationRecord
  has_many :gacha_logs, dependent: :destroy
  
  validates :content, presence: true
end
