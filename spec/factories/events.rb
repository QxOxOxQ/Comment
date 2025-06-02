FactoryBot.define do
  factory :event do
    user { nil }
    project { nil }
    event_type { "MyString" }
    content { "MyText" }
    old_status { 1 }
    new_status { 1 }
  end
end
