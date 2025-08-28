class AddCascadeDeleteToContents < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :contents, :articles, if_exists: true
    add_foreign_key :contents, :articles, on_delete: :cascade
    add_index :contents, :article_id, if_not_exists: true
  end
end
