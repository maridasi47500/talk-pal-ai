class CreateRoleplays < ActiveRecord::Migration[7.1]
  def change
    create_table :roleplays do |t|
      t.references :roleplay_cat, null: false, foreign_key: true
      t.string :title
      t.string :scenario
      t.string :pic

      t.timestamps
    end
  end
end
