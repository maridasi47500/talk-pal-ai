class CreateRoleplayCats < ActiveRecord::Migration[7.1]
  def change
    create_table :roleplay_cats do |t|
      t.string :name

      t.timestamps
    end
  end
end
