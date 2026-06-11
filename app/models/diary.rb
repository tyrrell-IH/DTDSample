class Diary < ApplicationRecord
  has_many :diary_entries, -> { order(:posted_at) }, dependent: :destroy
end
