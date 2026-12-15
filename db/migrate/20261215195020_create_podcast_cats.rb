class CreatePodcastCats < ActiveRecord::Migration[7.1]
  def change
    create_table :podcast_cats do |t|
      t.string :name

      t.timestamps
    end
  end
end
