class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :gacha_log, null: false, foreign_key: true, index: { unique: true }
      t.text :memo

      t.timestamps
    end
  end
end
