# app/controllers/movies_controller.rb
class MoviesController < ApplicationController
  def index
    @sort_column = params[:sort]
    if @sort_column
      @movies = Movie.order(@sort_column)
    else
      @movies = Movie.all
    end
  end
end
