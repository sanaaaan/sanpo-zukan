# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
gacha_items = [
  "道端に咲く「赤い花」",
  "可憐に咲く「白い花」",
  "元気をもらえる「黄色い花」",
  "ちょっと珍しい「紫や青い花」",
  "思わず見上げる「変な形の雲」",
  "一番背が高い「のっぽな木」",
  "アスファルトの隙間の「ど根性植物」",
  "つやつや光る「木の実や草の実」",
  "太陽の光が透ける「きれいな葉っぱ」",
  "足元で見つけた「丸い石」",
  "水面に景色が映る「水辺の風景」",
  "散歩道で出会った「小さな生き物」",
  "街の中で見つけた「まん丸いもの」",
  "遠くからでも目立つ「真っ赤なもの」",
  "パッと目を引く「黄色いもの」",
  "どこかに隠れている「ハート型に見えるもの」",
  "よく見ると「人の顔」に見えるもの",
  "歴史を感じる「石垣やレンガの壁」",
  "どこかへ続く「坂道や石の階段」",
  "街を見守る「お地蔵様や小さな祠」",
  "川や水路に架かる「小さな橋」",
  "ほっと一息つける「ベンチ」",
  "昭和の香り漂う「純喫茶・昔ながらの喫茶店」",
  "今も現役！地域の「町中華・昔ながらの食堂」",
  "ガラスケースが懐かしい「昔ながらの商店」",
  "つい入りたくなる「素敵な暖簾のお店」",
  "味わい深い「木製や手書きの看板」",
  "思わず読んでしまう「昔ながらの標語・注意書き看板」",
  "地域の歴史を感じる「年季の入った掲示板・ポスター」",
  "緑色やグレーが懐かしい「公衆電話ボックス」",
  "街角の赤い働き者「丸型ポスト・古い郵便受け」",
  "思わず笑顔になる「動物の置物」",
  "童心に返る「公園のブランコ」",
  "いい香りが漂う「街のパン屋さん」",
  "思わず目で追う「理髪店のクルクル（サインポール）」",
  "飲み物だけじゃない！？街で見つけた「自動販売機」"



  
]

gacha_items.each do |content|
  GachaItem.find_or_create_by!(content: content)
end

puts "お散歩のお題を #{GachaItem.count} 件登録しました！"
