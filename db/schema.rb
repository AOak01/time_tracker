# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_18_124321) do
  create_table "projects", force: :cascade do |table|
    table.string "client"
    table.datetime "created_at", null: false
    table.string "name"
    table.datetime "updated_at", null: false
  end

  create_table "time_entries", force: :cascade do |table|
    table.datetime "created_at", null: false
    table.date "date"
    table.text "description"
    table.decimal "hours"
    table.integer "project_id", null: false
    table.datetime "updated_at", null: false
    table.index ["project_id"], name: "index_time_entries_on_project_id"
  end

  add_foreign_key "time_entries", "projects"
end
