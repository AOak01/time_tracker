class ProjectsController <ApplicationController
  # CRUD databases, Create, Read, Update, Delete. Read (All for overview. Select specific entry for details)
  # Let users log hours against projects or clients. Show totals by day, week, and project.

  # GET request - list of all projects

  def index
    @projects = Project.all.includes(:time_entries)
    @client_name = @projects.group_by { |project| project.client }
  end

  # GET request for single project and time entries

  def show
    @project = Project.find(params[:id])
    @time_entries = @project.time_entries.order(date: :desc)
    @total_hours = @time_entries.sum(:hours)
    @hours_by_week = @time_entries.group_by { |entry| entry.date.strftime("%W") }
  end

  # create new project
  def new
    @project = Project.new
  end

  # Save created project to database (POST method)
  def create
    @project = Project.new(project_params)
    if @project.save
      redirect_to project_path(@project)
    else
      render :new
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])
    if @project.update(project_params)
      redirect_to project_path(@project)
    else
      render :edit
    end
  end

  def destroy
    @project = Project.find(params[:id])
    @project.destroy
    redirect_to projects_path
  end
end

  private

  def project_params
    params.require(:project).permit(:name, :client)
  end
