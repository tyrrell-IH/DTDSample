class CreateDiaryEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :diary_entries do |t|
      t.references :diary, null: false, foreign_key: true
      t.text :content
      t.datetime :posted_at
      t.string :discord_message_id

      t.timestamps
    end
  end
end
