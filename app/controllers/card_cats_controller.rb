class CardCatsController < ApplicationController
  before_action :set_card_cat, only: %i[ show edit update destroy ]

  # GET /card_cats or /card_cats.json
  def index
    @card_cats = CardCat.all
  end

  # GET /card_cats/1 or /card_cats/1.json
  def show
  end

  # GET /card_cats/new
  def new
    @card_cat = CardCat.new
  end

  # GET /card_cats/1/edit
  def edit
  end

  # POST /card_cats or /card_cats.json
  def create
    @card_cat = CardCat.new(card_cat_params)

    respond_to do |format|
      if @card_cat.save
        format.html { redirect_to @card_cat, notice: "Card cat was successfully created." }
        format.json { render :show, status: :created, location: @card_cat }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @card_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /card_cats/1 or /card_cats/1.json
  def update
    respond_to do |format|
      if @card_cat.update(card_cat_params)
        format.html { redirect_to @card_cat, notice: "Card cat was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @card_cat }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @card_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /card_cats/1 or /card_cats/1.json
  def destroy
    @card_cat.destroy!

    respond_to do |format|
      format.html { redirect_to card_cats_path, notice: "Card cat was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_card_cat
      @card_cat = CardCat.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def card_cat_params
      params.require(:card_cat).permit(:name, :pic)
    end
end
