class CreateCardCats < ActiveRecord::Migration[7.1]
  def change
    create_table :card_cats do |t|
      t.string :name
      t.string :pic

      t.timestamps
    end
  end
end
