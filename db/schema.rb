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

ActiveRecord::Schema[7.1].define(version: 2026_12_15_195615) do
  create_table "card_cats", force: :cascade do |t|
    t.string "name"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "cards", force: :cascade do |t|
    t.integer "card_cat_id", null: false
    t.string "word"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_cat_id"], name: "index_cards_on_card_cat_id"
  end

  create_table "character_prompts", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "user_id", null: false
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_prompts_on_character_id"
    t.index ["user_id"], name: "index_character_prompts_on_user_id"
  end

  create_table "characters", force: :cascade do |t|
    t.string "name"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "comments", force: :cascade do |t|
    t.integer "description_id", null: false
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["description_id"], name: "index_comments_on_description_id"
  end

  create_table "debate_topics", force: :cascade do |t|
    t.string "title"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "descriptions", force: :cascade do |t|
    t.integer "photo_id", null: false
    t.string "content"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["photo_id"], name: "index_descriptions_on_photo_id"
    t.index ["user_id"], name: "index_descriptions_on_user_id"
  end

  create_table "masterpieces", force: :cascade do |t|
    t.integer "character_id", null: false
    t.string "title"
    t.string "pic"
    t.string "url"
    t.string "piece_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_masterpieces_on_character_id"
  end

  create_table "opinion_comments", force: :cascade do |t|
    t.integer "opinion_id", null: false
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["opinion_id"], name: "index_opinion_comments_on_opinion_id"
  end

  create_table "opinions", force: :cascade do |t|
    t.integer "debate_topic_id", null: false
    t.integer "user_id", null: false
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["debate_topic_id"], name: "index_opinions_on_debate_topic_id"
    t.index ["user_id"], name: "index_opinions_on_user_id"
  end

  create_table "photos", force: :cascade do |t|
    t.string "pic"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "podcast_cats", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "podcasts", force: :cascade do |t|
    t.integer "podcast_cat_id", null: false
    t.string "title"
    t.string "subtitle"
    t.string "content"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["podcast_cat_id"], name: "index_podcasts_on_podcast_cat_id"
  end

  create_table "roleplay_cats", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roleplay_tasks", force: :cascade do |t|
    t.integer "roleplay_id", null: false
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["roleplay_id"], name: "index_roleplay_tasks_on_roleplay_id"
  end

  create_table "roleplays", force: :cascade do |t|
    t.integer "roleplay_cat_id", null: false
    t.string "title"
    t.string "scenario"
    t.string "pic"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["roleplay_cat_id"], name: "index_roleplays_on_roleplay_cat_id"
  end

  add_foreign_key "cards", "card_cats"
  add_foreign_key "character_prompts", "characters"
  add_foreign_key "character_prompts", "users"
  add_foreign_key "comments", "descriptions"
  add_foreign_key "descriptions", "photos"
  add_foreign_key "descriptions", "users"
  add_foreign_key "masterpieces", "characters"
  add_foreign_key "opinion_comments", "opinions"
  add_foreign_key "opinions", "debate_topics"
  add_foreign_key "opinions", "users"
  add_foreign_key "podcasts", "podcast_cats"
  add_foreign_key "roleplay_tasks", "roleplays"
  add_foreign_key "roleplays", "roleplay_cats"
end
