class Project < ApplicationRecord
  has_many :time_entries, dependant: destroy

  validates :name, presence: true
end
