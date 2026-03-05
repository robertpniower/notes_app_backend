class NotesController < ApplicationController

  def index
  if params[:project_id]
    # Nested: /projects/1/notes
    @project = Project.find(params[:project_id])
    @notes = @project.notes.includes(:latest_version, :category)
  else
    # Global: /notes
    # Fetch the 20 most recent notes across the whole app
    @notes = Note.includes(:latest_version, :category, :project)
                .order(updated_at: :desc)
                .limit(20)
  end

  # We use the :extended view so we get the category and version data
  render json: NoteBlueprint.render(@notes, view: :extended)
end
  def show
  @note = Note.includes(:latest_version).find(params[:id])

  render json: NoteBlueprint.render(@note, view: :with_version)
end
  def new
    @categories = Category.all
    @projects = Project.all
    @note = Note.new
  end

  def create
    @note = Note.new(note_params)

    if @note.save
      render json: NoteBlueprint.render(@note, view: :with_version), status: :created
    else
      render json: { errors: @note.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def note_params
    params.require(:note).permit(:title, :project_id, :category_id)
  end
end
