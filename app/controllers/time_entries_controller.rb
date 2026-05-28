class TimeEntriesController < ApplicationController
  def index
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
    @time_entry.save
  end

  def destroy
    @time_entry = TimeEntry.find(params[:id])
    @time_entry.destroy
  end

    private

  def time_entry_params
    params.require(:time_entry).permit(:hours, :date, :description)
  end
end
