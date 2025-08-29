class EmoveContentOrder < ActiveRecord::Migration[8.0]
  def change
    remove_column :contents, :order, :integer
  end
end
