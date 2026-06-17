class DiaryEntry < ApplicationRecord
  belongs_to :diary
  has_many :diary_attachments, dependent: :destroy
end
