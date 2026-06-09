class Diary < ApplicationRecord
  has_many :diary_entries, dependent: :destroy
end
