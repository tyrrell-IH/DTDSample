class CreateDiaryAttachments < ActiveRecord::Migration[8.1]
  def change
    create_table :diary_attachments do |t|
      t.references :diary_entry, null: false, foreign_key: true
      t.string :url
      t.string :content_type
      t.string :file_name
      t.integer :position
      t.string :discord_attachment_id

      t.timestamps
    end
  end
end
