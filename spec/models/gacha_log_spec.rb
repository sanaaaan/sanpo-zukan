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

  describe "1日1回判定メソッドのテスト" do
    let(:user) { create(:user) }

    it "今日引いていれば today_for でその履歴が取得でき、drawn_today? が true になること" do
      today_log = create(:gacha_log, user: user, draw_date: Date.current)

      expect(GachaLog.today_for(user)).to eq(today_log)
      expect(GachaLog.drawn_today?(user)).to be true
    end

    it "昨日しか引いていなければ today_for が nil で、drawn_today? が false になること" do
      create(:gacha_log, user: user, draw_date: Date.yesterday)

      expect(GachaLog.today_for(user)).to be_nil
      expect(GachaLog.drawn_today?(user)).to be false
    end

    it "未ログイン（nil）が渡された場合は nil と false を返すこと" do
      expect(GachaLog.today_for(nil)).to be_nil
      expect(GachaLog.drawn_today?(nil)).to be false
    end
  end
end
