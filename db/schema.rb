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

ActiveRecord::Schema[7.0].define(version: 2026_06_30_151900) do
  create_table "event_attendances", force: :cascade do |t|
    t.integer "attended_event_id"
    t.integer "attendee_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attended_event_id", "attendee_id"], name: "index_event_attendances_on_attended_event_id_and_attendee_id", unique: true
    t.index ["attended_event_id"], name: "index_event_attendances_on_attended_event_id"
    t.index ["attendee_id"], name: "index_event_attendances_on_attendee_id"
  end

  create_table "event_invitations", force: :cascade do |t|
    t.integer "event_id", null: false
    t.integer "invitee_id", null: false
    t.integer "inviter_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id", "invitee_id"], name: "index_event_invitations_on_event_id_and_invitee_id", unique: true
    t.index ["event_id"], name: "index_event_invitations_on_event_id"
    t.index ["invitee_id"], name: "index_event_invitations_on_invitee_id"
    t.index ["inviter_id"], name: "index_event_invitations_on_inviter_id"
  end

  create_table "events", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.datetime "date"
    t.string "location"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "creator_id"
    t.boolean "is_private", default: false, null: false
    t.index ["creator_id"], name: "index_events_on_creator_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "event_attendances", "events", column: "attended_event_id"
  add_foreign_key "event_attendances", "users", column: "attendee_id"
  add_foreign_key "event_invitations", "events"
  add_foreign_key "event_invitations", "users", column: "invitee_id"
  add_foreign_key "event_invitations", "users", column: "inviter_id"
  add_foreign_key "events", "users", column: "creator_id"
end
