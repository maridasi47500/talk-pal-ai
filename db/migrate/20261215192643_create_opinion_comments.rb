class CreateOpinionComments < ActiveRecord::Migration[7.1]
  def change
    create_table :opinion_comments do |t|
      t.references :opinion, null: false, foreign_key: true
      t.string :content

      t.timestamps
    end
  end
end
