class CreateDescriptions < ActiveRecord::Migration[7.1]
  def change
    create_table :descriptions do |t|
      t.references :photo, null: false, foreign_key: true
      t.string :content
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
