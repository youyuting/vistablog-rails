class Content < ApplicationRecord
  belongs_to :article

  enum :content_type, { text: 0, image: 1, video: 2 }
end
