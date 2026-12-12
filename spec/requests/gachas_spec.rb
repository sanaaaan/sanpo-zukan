require "rails_helper"

RSpec.describe "Gachas", type: :request do
  let(:user) { create(:user) }
  let!(:gacha_item) { create(:gacha_item) }

  describe "GET /gacha（ガチャ画面の表示）" do
    context "ログインしている場合" do
      before { sign_in user }

      it "ガチャ画面が正常に表示されること" do
        get gacha_path
        expect(response).to have_http_status(:success)
      end

      it "すでに今日引いている場合、今日のお題が表示されること" do
        create(:gacha_log, user: user, gacha_item: gacha_item, draw_date: Date.current)
        get gacha_path
        expect(response.body).to include(gacha_item.content)
      end
    end

    context "ログインしていない場合" do
      it "ログイン画面にリダイレクトされること" do
        get gacha_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "POST /gacha（ガチャを引く処理）" do
    context "ログインしている場合" do
      before { sign_in user }

      it "今日初めての抽選なら、ガチャ履歴が1件増えてガチャ画面へリダイレクトされること" do
        expect {
          post gacha_path
        }.to change(GachaLog, :count).by(1)

        expect(response).to redirect_to(gacha_path)
      end

      it "今日すでに引いている場合、履歴は増えず案内メッセージ付きでリダイレクトされること" do
        create(:gacha_log, user: user, gacha_item: gacha_item, draw_date: Date.current)

        expect {
          post gacha_path
        }.not_to change(GachaLog, :count)

        expect(response).to redirect_to(gacha_path)
        expect(flash[:alert]).to eq("本日のガチャはすでに引いています！今日のお題を楽しんでくださいね。")
      end

      it "お題が0件の場合、履歴は増えず準備中メッセージ付きでリダイレクトされること" do
        GachaItem.delete_all

        expect {
          post gacha_path
        }.not_to change(GachaLog, :count)

        expect(response).to redirect_to(gacha_path)
        expect(flash[:alert]).to eq("現在お題が準備中です。")
      end
    end

    context "ログインしていない場合" do
      it "ガチャを引けずログイン画面にリダイレクトされること" do
        expect {
          post gacha_path
        }.not_to change(GachaLog, :count)

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
