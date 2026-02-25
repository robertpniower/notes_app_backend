class AddNote < ActiveRecord::Migration[7.1]
  def change
    add_column :projects, :note_count, :integer, default: 0, null: false
  end
end
