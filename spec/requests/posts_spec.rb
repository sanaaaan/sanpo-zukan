require "rails_helper"

RSpec.describe "Posts", type: :request do
  let(:user) { create(:user) }
  let!(:gacha_log) { create(:gacha_log, user: user, draw_date: Date.current) }
  let(:image_file) { fixture_file_upload("spec/fixtures/files/test_image.jpg", "image/jpeg") }


  describe "GET /posts（投稿一覧画面）" do
    context "ログインしている場合" do
      before { sign_in user }

      it "投稿一覧画面が正常に表示され、投稿内容（お題・メモ）が表示されること" do
        create(:post, user: user, gacha_log: gacha_log, memo: "一番目の投稿メモ")

        get posts_path
        expect(response).to have_http_status(:success)
        expect(response.body).to include(gacha_log.gacha_item.content)
        expect(response.body).to include("一番目の投稿メモ")
      end

      it "投稿日時の新しい順に並んでいること" do
        older_log = create(:gacha_log, user: user, draw_date: Date.yesterday)
        create(:post, user: user, gacha_log: older_log, memo: "古い投稿メモ", created_at: 1.day.ago)
        create(:post, user: user, gacha_log: gacha_log, memo: "新しい投稿メモ", created_at: Time.current)

        get posts_path
        expect(response.body.index("新しい投稿メモ")).to be < response.body.index("古い投稿メモ")
      end
    end

    context "ログインしていない場合" do
      it "ログイン画面にリダイレクトされること" do
        get posts_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "GET /posts/:id（投稿詳細画面）" do
    let!(:post_record) { create(:post, user: user, gacha_log: gacha_log, memo: "詳細画面用のメモ") }

    context "ログインしている場合" do
      before { sign_in user }

      it "投稿詳細画面が正常に表示され、お題・メモ・投稿者名が表示されること" do
        get post_path(post_record)
        expect(response).to have_http_status(:success)
        expect(response.body).to include(gacha_log.gacha_item.content)
        expect(response.body).to include("詳細画面用のメモ")
        expect(response.body).to include(user.name)
      end
    end

    context "ログインしていない場合" do
      it "ログイン画面にリダイレクトされること" do
        get post_path(post_record)
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "GET /posts/new（新規投稿画面）" do
    context "ログインしている場合" do
      before { sign_in user }

      it "未投稿のガチャ履歴があれば投稿画面とお題が正常に表示されること" do
        get new_post_path
        expect(response).to have_http_status(:success)
        expect(response.body).to include(gacha_log.gacha_item.content)
      end

      it "未投稿のガチャ履歴が1件もなければガチャ画面へリダイレクトされること" do
        create(:post, user: user, gacha_log: gacha_log)
        get new_post_path
        expect(response).to redirect_to(gacha_path)
      end
    end

    context "ログインしていない場合" do
      it "ログイン画面にリダイレクトされること" do
        get new_post_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "POST /posts（投稿保存処理）" do
    context "ログインしている場合" do
      before { sign_in user }

      it "画像とメモを入力すれば投稿が1件増え、投稿一覧画面へリダイレクトされること" do
        expect {
          post posts_path, params: { post: { gacha_log_id: gacha_log.id, image: image_file, memo: "楽しいお散歩でした" } }
        }.to change(Post, :count).by(1)

        expect(response).to redirect_to(posts_path)
      end

      it "画像が未添付の場合は保存されず、422エラーでフォームを再表示すること" do
        expect {
          post posts_path, params: { post: { gacha_log_id: gacha_log.id, memo: "画像なし" } }
        }.not_to change(Post, :count)

        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "他人のガチャ履歴IDが指定された場合は保存されず、ガチャ画面へリダイレクトされること" do
        other_log = create(:gacha_log)

        expect {
          post posts_path, params: { post: { gacha_log_id: other_log.id, image: image_file, memo: "不正リクエスト" } }
        }.not_to change(Post, :count)

        expect(response).to redirect_to(gacha_path)
      end
    end

    context "ログインしていない場合" do
      it "投稿できずログイン画面にリダイレクトされること" do
        expect {
          post posts_path, params: { post: { gacha_log_id: gacha_log.id, image: image_file, memo: "未ログイン" } }
        }.not_to change(Post, :count)

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "DELETE /posts/:id（投稿削除処理）" do
    let!(:post_record) { create(:post, user: user, gacha_log: gacha_log) }

    context "ログインしている場合" do
      before { sign_in user }

      it "自分の投稿であれば削除でき、投稿一覧画面へリダイレクトされること" do
        expect {
          delete post_path(post_record)
        }.to change(Post, :count).by(-1)

        expect(response).to redirect_to(posts_path)
      end

      it "他人の投稿は削除できないこと" do
        other_post = create(:post)

        expect {
          delete post_path(other_post)
        }.not_to change(Post, :count)

        expect(response).to have_http_status(:not_found)
      end
    end

    context "ログインしていない場合" do
      it "削除できずログイン画面にリダイレクトされること" do
        expect {
          delete post_path(post_record)
        }.not_to change(Post, :count)

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
