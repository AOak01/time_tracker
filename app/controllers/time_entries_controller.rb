# This file controls time entries, allows CRUD of time worked on a project.


def index
  @time_entries = TimeEntry.all.includes(:project).order.(date: :desc)
  @time_entries = hours.TimeEntry.sum(:hours)
end

def create_time_entry
  @project = Project.find(params[:project_id])
  @time_entries = TimeEntry.new
end

# save time entry for project (POST method)
def save_time_entry
  @project = Project.find(params [ :project_id ])
  @time_entries = TimeEntry.save
end

def delete_time_entry
  @time_entries = TimeEntry.find(params [ :id ])
  @time_entries = TimeEntry.destroy
end
