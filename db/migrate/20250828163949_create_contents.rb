class CreateContents < ActiveRecord::Migration[8.0]
  def change
    create_table :contents do |t|
      t.integer :order
      t.integer :content_type
      t.text :body
      t.references :article, null: false, foreign_key: true

      t.timestamps
    end
  end
end
