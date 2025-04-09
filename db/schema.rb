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

ActiveRecord::Schema[7.2].define(version: 2025_04_09_135215) do
  create_table "processo_seis", force: :cascade do |t|
    t.string "numero_processo"
    t.string "origem_processo"
    t.date "data_chegada"
    t.date "prazo"
    t.date "prazo_final"
    t.string "situacao"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "observacao"
    t.string "associado"
    t.string "responsavel"
    t.string "localizacao"
    t.string "assunto"
  end
end
