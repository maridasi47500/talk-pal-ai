class CreateCharacterPrompts < ActiveRecord::Migration[7.1]
  def change
    create_table :character_prompts do |t|
      t.references :character, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :content

      t.timestamps
    end
  end
end
