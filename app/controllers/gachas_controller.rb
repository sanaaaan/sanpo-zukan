class GachasController < ApplicationController
  before_action :authenticate_user!

  def show
    # 今日すでに引いていれば @today_log に履歴が入る（未抽選なら nil）
    @today_log = GachaLog.today_for(current_user)
  end

  def create
    # ① 連続クリック等で2回目が送られた場合のガード
    if GachaLog.drawn_today?(current_user)
      redirect_to gacha_path, alert: "本日のガチャはすでに引いています！今日のお題を楽しんでくださいね。"
      return
    end

    # ② 登録されているお題からランダムに1つ選ぶ
    item = GachaItem.order("RANDOM()").first

    # ③ お題が0件だった場合の安全対策
    if item.nil?
      redirect_to gacha_path, alert: "現在お題が準備中です。"
      return
    end

    # ④ 今日のガチャ履歴を保存
    gacha_log = current_user.gacha_logs.build(gacha_item: item, draw_date: Date.current)

    if gacha_log.save
      redirect_to gacha_path, notice: "今日の散歩ガチャを引きました！"
    else
      redirect_to gacha_path, alert: "ガチャを引けませんでした。時間をおいて再度お試しください。"
    end
  end
end
