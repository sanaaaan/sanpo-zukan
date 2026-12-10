require "rails_helper"

RSpec.describe GachaLog, type: :model do
  describe "バリデーションのテスト" do
    it "ユーザー・お題・引いた日付があれば有効であること" do
      gacha_log = build(:gacha_log)
      expect(gacha_log).to be_valid
    end

    it "引いた日付（draw_date）がなければ無効であること" do
      gacha_log = build(:gacha_log, draw_date: nil)
      expect(gacha_log).to be_invalid
    end

    it "同じユーザーが同じ日付で2回保存しようとすると無効であること" do
      user = create(:user)
      create(:gacha_log, user: user, draw_date: Date.current)
      duplicate_log = build(:gacha_log, user: user, draw_date: Date.current)
      expect(duplicate_log).to be_invalid
    end

    it "別のユーザーであれば同じ日付でも有効であること" do
      create(:gacha_log, draw_date: Date.current)
      other_user_log = build(:gacha_log, draw_date: Date.current)
      expect(other_user_log).to be_valid
    end

    it "同じユーザーでも日付が違えば有効であること" do
      user = create(:user)
      create(:gacha_log, user: user, draw_date: Date.current)
      tomorrow_log = build(:gacha_log, user: user, draw_date: Date.current + 1.day)
      expect(tomorrow_log).to be_valid
    end

    it "ユーザーが紐づいていなければ無効であること" do
      gacha_log = build(:gacha_log, user: nil)
      expect(gacha_log).to be_invalid
    end

    it "お題（gacha_item）が紐づいていなければ無効であること" do
      gacha_log = build(:gacha_log, gacha_item: nil)
      expect(gacha_log).to be_invalid
    end
  end
end
