class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_unposted_logs, only: %i[new create]

  def index
    @posts = Post.includes(:user, image_attachment: :blob, gacha_log: :gacha_item)
                 .order(created_at: :desc)
  end

  def show
    @post = Post.includes(:user, image_attachment: :blob, gacha_log: :gacha_item)
                .find(params[:id])
  end

  def new
    # 未投稿のガチャ履歴が1件もなければガチャ画面へ案内する
    if @unposted_logs.empty?
      redirect_to gacha_path, alert: "投稿できるガチャのお題がありません。まずはガチャを引いてみましょう！"
      return
    end

    # URLに ?gacha_log_id=5 のように指定があればそれを初期選択、なければ最新の履歴を選択
    @post = current_user.posts.build(gacha_log_id: params[:gacha_log_id] || @unposted_logs.first.id)
  end

  def create
    @post = current_user.posts.build(post_params)

    # 自分の未投稿ガチャ履歴の中から選ばれているか安全チェック
    unless @unposted_logs.exists?(id: @post.gacha_log_id)
      redirect_to gacha_path, alert: "無効なお題が選択されました。"
      return
    end

    if @post.save
      redirect_to posts_path, notice: "お散歩の記録を投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    post = current_user.posts.find(params[:id])
    post.destroy
    redirect_to posts_path, notice: "投稿を削除しました。"
  end

  private

  # ログイン中のユーザーが引いたガチャのうち、「まだ投稿していない履歴」を新しい順に取得
  def set_unposted_logs
    @unposted_logs = current_user.gacha_logs
                                 .left_joins(:post)
                                 .where(posts: { id: nil })
                                 .includes(:gacha_item)
                                 .order(draw_date: :desc)
  end

  def post_params
    params.require(:post).permit(:gacha_log_id, :image, :memo)
  end
end
