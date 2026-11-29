class Api::V1::PaintingsController < ApplicationController
  before_action :set_painting, only: %i[show update destroy]

  def index
    render json: Painting.includes(:artist).order(:title), include: :artist
  end

  def show
    render json: @painting, include: :artist
  end

  def create
    painting = Painting.new(painting_params)
    return render(json: painting, include: :artist, status: :created) if painting.save

    render_validation_errors(painting)
  end

  def update
    return render(json: @painting, include: :artist) if @painting.update(painting_params)

    render_validation_errors(@painting)
  end

  def destroy
    @painting.destroy!
    head :no_content
  end

  private

  def set_painting
    @painting = Painting.find(params[:id])
  end

  def painting_params
    params.require(:painting).permit(:title, :style, :price, :url, :artist_id)
  end
end
