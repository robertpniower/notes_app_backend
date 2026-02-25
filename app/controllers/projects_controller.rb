class ProjectsController < ApplicationController

  def index

    @projects = Project.includes(:notes).all
    render json: ProjectBlueprint.render(@projects)
  end

  def show
    # We use nested includes to fetch everything in just 3 queries
    @project = Project.includes(notes: :latest_version).find(params[:id])

    render json: ProjectBlueprint.render(@project, view: :extended)
  end

  def new
    @categories = Category.all
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)

    if @project.save
      render json: ProjectBlueprint.render(@project), status: :created
    else
      render json: { errors: @project.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    @project = Project.find(params[:id])

    if @project.update(project_params)
      render json: ProjectBlueprint.render(@project)
    else
      render json: { errors: @project.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def project_params
    params.require(:project).permit(:title, :description, :category_id)
  end
end
