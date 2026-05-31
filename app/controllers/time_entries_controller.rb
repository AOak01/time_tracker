class TimeEntriesController < ApplicationController
  def index
    @project = Project.find(params[:project_id])
    @time_entries = TimeEntry.all.includes(:project).order(date: :desc)
    @total_hours = TimeEntry.sum(:hours)
  end

  def new
    @project = Project.find(params[:project_id])
    @time_entry = TimeEntry.new
  end

  def create
    @project = Project.find(params[:project_id])
    @time_entry = TimeEntry.new(time_entry_params)
    @time_entry.project = @project
    if @time_entry.save
      redirect_to project_path(@project)
    else
      render :new
    end
  end

  def edit
    @project = Project.find(params[:project_id])
    @time_entry = TimeEntry.find(params[:id])
  end

  def update
    @project = Project.find(params[:project_id])
    @time_entry = TimeEntry.find(params[:id])
    if @time_entry.update(time_entry_params)
      redirect_to project_path(@project)
    else
      render :edit
    end
  end


  def destroy
    @project = Project.find(params[:project_id])
    @time_entry = TimeEntry.find(params[:id])
    if @time_entry.destroy
      redirect_to project_path(@project)
    else
      render :destroy
    end
  end

    private

  def time_entry_params
    params.require(:time_entry).permit(:hours, :date, :description)
  end
end
