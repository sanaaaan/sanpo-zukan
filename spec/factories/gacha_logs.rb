FactoryBot.define do
  factory :gacha_log do
    association :user
    association :gacha_item
    draw_date { Date.current }
  end
end
