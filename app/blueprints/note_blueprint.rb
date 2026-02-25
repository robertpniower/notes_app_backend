# app/blueprints/note_blueprint.rb
# app/blueprints/note_blueprint.rb
class NoteBlueprint < Blueprinter::Base
  identifier :id
  fields :title

  # This is the view the ProjectsController uses
  view :with_version do
    association :latest_version, blueprint: NoteVersionBlueprint
  end

  # This is the view your NotesController#index is looking for
  view :extended do
    include_view :with_version # Reuses the latest_version logic
    association :category, blueprint: CategoryBlueprint
    # Add any other fields you want specifically for the notes index
  end
end
