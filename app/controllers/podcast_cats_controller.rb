class PodcastCatsController < ApplicationController
  before_action :set_podcast_cat, only: %i[ show edit update destroy ]

  # GET /podcast_cats or /podcast_cats.json
  def index
    @podcast_cats = PodcastCat.all
  end

  # GET /podcast_cats/1 or /podcast_cats/1.json
  def show
  end

  # GET /podcast_cats/new
  def new
    @podcast_cat = PodcastCat.new
  end

  # GET /podcast_cats/1/edit
  def edit
  end

  # POST /podcast_cats or /podcast_cats.json
  def create
    @podcast_cat = PodcastCat.new(podcast_cat_params)

    respond_to do |format|
      if @podcast_cat.save
        format.html { redirect_to @podcast_cat, notice: "Podcast cat was successfully created." }
        format.json { render :show, status: :created, location: @podcast_cat }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @podcast_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /podcast_cats/1 or /podcast_cats/1.json
  def update
    respond_to do |format|
      if @podcast_cat.update(podcast_cat_params)
        format.html { redirect_to @podcast_cat, notice: "Podcast cat was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @podcast_cat }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @podcast_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /podcast_cats/1 or /podcast_cats/1.json
  def destroy
    @podcast_cat.destroy!

    respond_to do |format|
      format.html { redirect_to podcast_cats_path, notice: "Podcast cat was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_podcast_cat
      @podcast_cat = PodcastCat.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def podcast_cat_params
      params.require(:podcast_cat).permit(:name)
    end
end
