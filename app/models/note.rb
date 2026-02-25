# app/models/note.rb
class Note < ApplicationRecord
  belongs_to :project
  belongs_to :category
  has_many :note_versions, dependent: :destroy

  # This creates a helper to get only the most recent version
  has_one :latest_version, -> { order(created_at: :desc) }, class_name: "NoteVersion"
end
