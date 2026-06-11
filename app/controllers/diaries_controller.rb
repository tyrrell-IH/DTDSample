class DiariesController < ApplicationController
  def index
    @diaries = Diary.all.order(date: :asc)
  end
end
