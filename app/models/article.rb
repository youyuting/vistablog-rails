class Article < ApplicationRecord
    has_many :contents, dependent: :delete_all
end
