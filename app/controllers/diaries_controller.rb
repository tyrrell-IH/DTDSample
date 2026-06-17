class DiariesController < ApplicationController
  def index
    @diaries = Diary.all.order(date: :asc)
  end

  def show
    @diary = Diary.find(params[:id])
  end
end
