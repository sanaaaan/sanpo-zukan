
FactoryBot.define do
  factory :post do
    association :user
    association :gacha_log
    memo { "お散歩中に見つけました！" }

    after(:build) do |post|
      post.image.attach(
        io: File.open(Rails.root.join("spec/fixtures/files/test_image.jpg")),
        filename: "test_image.jpg",
        content_type: "image/jpeg"
      )
    end
  end
end
