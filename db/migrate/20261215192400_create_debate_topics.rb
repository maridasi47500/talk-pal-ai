class CreateDebateTopics < ActiveRecord::Migration[7.1]
  def change
    create_table :debate_topics do |t|
      t.string :title
      t.string :pic

      t.timestamps
    end
  end
end
