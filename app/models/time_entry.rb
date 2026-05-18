class TimeEntry < ApplicationRecord
  belongs_to :project

  validates :hours, presence: true, numericality: { greater_than: 0 }
  validates :date, presence: true
end
