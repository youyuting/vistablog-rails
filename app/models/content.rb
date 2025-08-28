class Content < ApplicationRecord
  belongs_to :article

  enum :content_type, { Text: 0, Image: 1, Video: 2 }
end
