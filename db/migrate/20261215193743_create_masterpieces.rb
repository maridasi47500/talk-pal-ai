class CreateMasterpieces < ActiveRecord::Migration[7.1]
  def change
    create_table :masterpieces do |t|
      t.references :character, null: false, foreign_key: true
      t.string :title
      t.string :pic
      t.string :url
      t.string :piece_type

      t.timestamps
    end
  end
end
