# app/blueprints/project_blueprint.rb
class ProjectBlueprint < Blueprinter::Base
  identifier :id
  fields :title, :description

  view :extended do
    # Here we point to the view we just defined above
    association :notes, blueprint: NoteBlueprint, view: :with_version
  end
end
