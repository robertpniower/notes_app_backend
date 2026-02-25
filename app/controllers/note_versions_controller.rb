class NoteVersionsController < ApplicationController

  def index

    @note = Note.find(params[:note_id])
    @note_versions = @note.note_versions.order(created_at: :desc)

    render json: NoteVersionBlueprint.render(@note_versions)
  end

  def show
    @note_version = NoteVersion.find(params[:id])

    render json: NoteVersionBlueprint.render(@note_version)
  end

  def new
    @note = Note.find(params[:note_id])
    @note_version = NoteVersion.new
  end

  def create
    @note_version = NoteVersion.new(note_version_params)

    if @note_version.save
      render json: NoteVersionBlueprint.render(@note_version), status: :created
    else
      render json: { errors: @note_version.errors.full_messages }, status: :unprocessable_entity
    end
  end
  private

  def note_version_params
    params.require(:note_version).permit(:content, :note_id)
  end
end
