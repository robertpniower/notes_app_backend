class ProjectBlueprint < Blueprinter::Base
  identifier :id
  fields :title, :description

  view :extended do
    association :notes, blueprint: NoteBlueprint, view: :with_version
  end
end
