
class NoteBlueprint < Blueprinter::Base
  identifier :id
  fields :title

  view :with_version do
    association :latest_version, blueprint: NoteVersionBlueprint
  end

  view :extended do
    include_view :with_version
    association :category, blueprint: CategoryBlueprint
  end
end
