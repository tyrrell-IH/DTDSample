class DiaryEntry < ApplicationRecord
  belongs_to :diary
  has_many :diary_attachment, dependent: :destroy
end
