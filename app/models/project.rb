class Project < ApplicationRecord
  has_many :time_entries, dependent: :destroy

  validates :name, presence: true
end
