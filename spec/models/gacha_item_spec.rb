require "rails_helper"

RSpec.describe GachaItem, type: :model do
  describe "バリデーションのテスト" do
    it "お題（content）があれば有効であること" do
      gacha_item = build(:gacha_item)
      expect(gacha_item).to be_valid
    end

    it "お題（content）が空欄なら無効であること" do
      gacha_item = build(:gacha_item, content: nil)
      expect(gacha_item).to be_invalid
    end
  end
end
