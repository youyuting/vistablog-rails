class Article < ApplicationRecord
  has_many :contents, dependent: :delete_all
  validates :title, presence: true
  validates :title, length: { minimum: 5,  maximum: 80 }

  def content
    # todo
    self.contents.order(:created_at).map do |content|
        {
        type: content.content_type,
        content: content.body,
        src: content.image_src
        }
    end
  end
end
