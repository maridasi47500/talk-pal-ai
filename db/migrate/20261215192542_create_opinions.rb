class CreateOpinions < ActiveRecord::Migration[7.1]
  def change
    create_table :opinions do |t|
      t.references :debate_topic, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :content

      t.timestamps
    end
  end
end
