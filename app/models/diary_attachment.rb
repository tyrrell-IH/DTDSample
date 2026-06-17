class DiaryAttachment < ApplicationRecord
  belongs_to :diary_entry

  def broken?
    time_of_expiry.past?
  end

  private

  def time_of_expiry
    query = URI.parse(url).query

    ex = Rack::Utils.parse_query(query)["ex"]
    Time.at(ex.to_i(16))
  end
end
