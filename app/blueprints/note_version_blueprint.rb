class NoteVersionBlueprint < Blueprinter::Base
  identifier :id
  fields :content, :created_at, :updated_at


  field :created_at do |version|
    version.created_at.iso8601
  end

  field :updated_at do |version|
    version.updated_at.iso8601
  end
end
