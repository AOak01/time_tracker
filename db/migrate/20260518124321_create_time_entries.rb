class CreateTimeEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :time_entries do |t|
      t.references :project, null: false, foreign_key: true
      t.decimal :hours
      t.date :date
      t.text :description

      t.timestamps
    end
  end
end
