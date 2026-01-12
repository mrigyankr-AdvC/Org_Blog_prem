class AddPinnedToBlogs < ActiveRecord::Migration[7.1]
  def change
    add_column :blogs, :pinned, :boolean, default: false, null: false
  end
end
