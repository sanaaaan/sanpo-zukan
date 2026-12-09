class CreateGachaLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :gacha_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.references :gacha_item, null: false, foreign_key: true
      t.date :draw_date, null: false

      t.timestamps
    end

    # 同じユーザーが同じ日付で2回以上保存できないようにする重複禁止ルール
    add_index :gacha_logs, [ :user_id, :draw_date ], unique: true
  end
end
