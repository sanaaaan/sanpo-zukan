require 'rails_helper'

RSpec.describe Post, type: :model do
  describe "バリデーションのテスト" do
    it "ユーザー・ガチャ履歴・画像があれば有効であること（メモは空でも可）" do
      post = build(:post, memo: nil)
      expect(post).to be_valid
    end

    it "画像（image）が添付されていなければ無効であること" do
      post = build(:post)
      post.image.detach
      expect(post).to be_invalid
    end

    it "一言メモ（memo）が100文字以内であれば有効であること" do
      post = build(:post, memo: "あ" * 100)
      expect(post).to be_valid
    end

    it "一言メモ（memo）が101文字以上であれば無効であること" do
      post = build(:post, memo: "あ" * 101)
      expect(post).to be_invalid
    end

    it "同じガチャ履歴（gacha_log）に対して2回投稿しようとすると無効であること" do
      gacha_log = create(:gacha_log)
      create(:post, gacha_log: gacha_log)
      duplicate_post = build(:post, gacha_log: gacha_log)
      expect(duplicate_post).to be_invalid
    end
  end
end
