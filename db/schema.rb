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

ActiveRecord::Schema[8.1].define(version: 2026_04_10_015413) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "cart_events", force: :cascade do |t|
    t.bigint "cart_id", null: false
    t.datetime "created_at", null: false
    t.string "event_id"
    t.string "event_type"
    t.datetime "occurred_at"
    t.jsonb "payload"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id"], name: "index_cart_events_on_cart_id"
    t.index ["event_id"], name: "index_cart_events_on_event_id"
    t.index ["tenant_id"], name: "index_cart_events_on_tenant_id"
  end

  create_table "carts", force: :cascade do |t|
    t.datetime "abandoned_at"
    t.datetime "created_at", null: false
    t.string "external_id"
    t.datetime "recovered_at"
    t.string "status"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id"], name: "index_carts_on_tenant_id"
  end

  create_table "recovery_rules", force: :cascade do |t|
    t.integer "abandoned_after_minutes"
    t.datetime "created_at", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id"], name: "index_recovery_rules_on_tenant_id"
  end

  create_table "tenants", force: :cascade do |t|
    t.string "api_key"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["api_key"], name: "index_tenants_on_api_key"
  end

  add_foreign_key "cart_events", "carts"
  add_foreign_key "cart_events", "tenants"
  add_foreign_key "carts", "tenants"
  add_foreign_key "recovery_rules", "tenants"
end
