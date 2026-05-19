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

ActiveRecord::Schema[8.1].define(version: 2026_05_19_022225) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "categoria", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome"
    t.datetime "updated_at", null: false
  end

  create_table "fornecedores", id: :serial, force: :cascade do |t|
    t.string "cnpj", limit: 18
    t.datetime "created_at", default: -> { "now()" }, null: false
    t.string "nome", limit: 255, null: false
    t.datetime "updated_at", default: -> { "now()" }, null: false
  end

  create_table "produtos", force: :cascade do |t|
    t.bigint "categoria_id", null: false
    t.datetime "created_at", null: false
    t.bigint "fornecedor_id"
    t.string "nome"
    t.decimal "preco"
    t.integer "quantidade"
    t.datetime "updated_at", null: false
    t.index ["categoria_id"], name: "index_produtos_on_categoria_id"
    t.index ["fornecedor_id"], name: "index_produtos_on_fornecedor_id"
  end

  add_foreign_key "produtos", "categoria"
  add_foreign_key "produtos", "fornecedores"
end
