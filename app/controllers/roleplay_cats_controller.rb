class RoleplayCatsController < ApplicationController
  before_action :set_roleplay_cat, only: %i[ show edit update destroy ]

  # GET /roleplay_cats or /roleplay_cats.json
  def index
    @roleplay_cats = RoleplayCat.all
  end

  # GET /roleplay_cats/1 or /roleplay_cats/1.json
  def show
  end

  # GET /roleplay_cats/new
  def new
    @roleplay_cat = RoleplayCat.new
  end

  # GET /roleplay_cats/1/edit
  def edit
  end

  # POST /roleplay_cats or /roleplay_cats.json
  def create
    @roleplay_cat = RoleplayCat.new(roleplay_cat_params)

    respond_to do |format|
      if @roleplay_cat.save
        format.html { redirect_to @roleplay_cat, notice: "Roleplay cat was successfully created." }
        format.json { render :show, status: :created, location: @roleplay_cat }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @roleplay_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /roleplay_cats/1 or /roleplay_cats/1.json
  def update
    respond_to do |format|
      if @roleplay_cat.update(roleplay_cat_params)
        format.html { redirect_to @roleplay_cat, notice: "Roleplay cat was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @roleplay_cat }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @roleplay_cat.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /roleplay_cats/1 or /roleplay_cats/1.json
  def destroy
    @roleplay_cat.destroy!

    respond_to do |format|
      format.html { redirect_to roleplay_cats_path, notice: "Roleplay cat was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_roleplay_cat
      @roleplay_cat = RoleplayCat.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def roleplay_cat_params
      params.require(:roleplay_cat).permit(:name)
    end
end
