class CreateCards < ActiveRecord::Migration[7.1]
  def change
    create_table :cards do |t|
      t.references :card_cat, null: false, foreign_key: true
      t.string :word
      t.string :pic

      t.timestamps
    end
  end
end
