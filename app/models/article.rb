class Article < ApplicationRecord
  has_many :contents, dependent: :delete_all

  def content
    # todo
    self.contents.order(:created_at).map do |content|
        {
        type: content.content_type, # 如果有 content_type 关联可改为 content.content_type.name
        content: content.body,
        order: content.order
        }
    end
  end
end
