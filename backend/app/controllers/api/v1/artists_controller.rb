class Api::V1::ArtistsController < ApplicationController
  before_action :set_artist, only: %i[show update destroy]

  def index
    render json: Artist.includes(:paintings).order(:name), include: :paintings
  end

  def show
    render json: @artist, include: :paintings
  end

  def create
    artist = Artist.new(artist_params)
    return render(json: artist, include: :paintings, status: :created) if artist.save

    render_validation_errors(artist)
  end

  def update
    return render(json: @artist, include: :paintings) if @artist.update(artist_params)

    render_validation_errors(@artist)
  end

  def destroy
    @artist.destroy!
    head :no_content
  end

  private

  def set_artist
    @artist = Artist.find(params[:id])
  end

  def artist_params
    params.require(:artist).permit(:name, :age, :gender)
  end
end
