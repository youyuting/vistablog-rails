class Content < ApplicationRecord
  belongs_to :article

  enum :content_type, { text: 0, image: 1, video: 2 }

  validates :body, presence: true
  validates :image_src, presence: true, if: :image?
end
