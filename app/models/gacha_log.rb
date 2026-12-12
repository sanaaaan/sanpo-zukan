class GachaLog < ApplicationRecord
  belongs_to :user
  belongs_to :gacha_item
  has_one :post, dependent: :destroy

  validates :draw_date, presence: true, uniqueness: { scope: :user_id }

  # ① 指定したユーザーが「今日」引いたガチャ履歴を1件探す（未ログインや未抽選なら nil を返す）
  def self.today_for(user)
    return nil unless user

    find_by(user: user, draw_date: Date.current)
  end

  # ② 指定したユーザーが「今日すでに引いているか」を true / false で返す
  def self.drawn_today?(user)
    today_for(user).present?
  end
end
