class NotesController < ApplicationController

  def index
  @project = Project.find(params[:project_id])
  @notes = @project.notes.includes(:category).all

  # Use a view that doesn't trigger the Project association
  render json: NoteBlueprint.render(@notes, view: :extended)
  end

  def show
    @note = Note.find(params[:id])

    note_versions = @note.note_versions.order(created_at: :desc)
    @latest_note_version = note_versions.first

    render json: NoteBlueprint.render(@note, context: { latest_note_version: @latest_note_version })
  end

  def new
    @categories = Category.all
    @projects = Project.all
    @note = Note.new
  end

  def create
    @note = Note.new(note_params)

    if @note.save
      render json: NoteBlueprint.render(@note, context: { latest_note_version: @note.note_versions.first }), status: :created
    else
      render json: { errors: @note.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def note_params
    params.require(:note).permit(:title, :project_id, :category_id)
  end
end
