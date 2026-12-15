class CreatePodcasts < ActiveRecord::Migration[7.1]
  def change
    create_table :podcasts do |t|
      t.references :podcast_cat, null: false, foreign_key: true
      t.string :title
      t.string :subtitle
      t.string :content
      t.string :pic

      t.timestamps
    end
  end
end
