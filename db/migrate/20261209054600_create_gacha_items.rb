class CreateGachaItems < ActiveRecord::Migration[8.1]
  def change
    create_table :gacha_items do |t|
      t.string :content, null: false

      t.timestamps
    end
  end
end
