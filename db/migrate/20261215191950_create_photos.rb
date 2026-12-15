class CreatePhotos < ActiveRecord::Migration[7.1]
  def change
    create_table :photos do |t|
      t.string :pic
      t.string :title

      t.timestamps
    end
  end
end
