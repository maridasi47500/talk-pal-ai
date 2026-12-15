class CreateRoleplayTasks < ActiveRecord::Migration[7.1]
  def change
    create_table :roleplay_tasks do |t|
      t.references :roleplay, null: false, foreign_key: true
      t.string :content

      t.timestamps
    end
  end
end
