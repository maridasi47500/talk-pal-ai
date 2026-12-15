class RoleplaysController < ApplicationController
  before_action :set_roleplay, only: %i[ show edit update destroy ]

  # GET /roleplays or /roleplays.json
  def index
    @roleplays = Roleplay.all
  end

  # GET /roleplays/1 or /roleplays/1.json
  def show
  end

  # GET /roleplays/new
  def new
    @roleplay = Roleplay.new
  end

  # GET /roleplays/1/edit
  def edit
  end

  # POST /roleplays or /roleplays.json
  def create
    @roleplay = Roleplay.new(roleplay_params)

    respond_to do |format|
      if @roleplay.save
        format.html { redirect_to @roleplay, notice: "Roleplay was successfully created." }
        format.json { render :show, status: :created, location: @roleplay }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @roleplay.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /roleplays/1 or /roleplays/1.json
  def update
    respond_to do |format|
      if @roleplay.update(roleplay_params)
        format.html { redirect_to @roleplay, notice: "Roleplay was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @roleplay }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @roleplay.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /roleplays/1 or /roleplays/1.json
  def destroy
    @roleplay.destroy!

    respond_to do |format|
      format.html { redirect_to roleplays_path, notice: "Roleplay was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_roleplay
      @roleplay = Roleplay.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def roleplay_params
      params.require(:roleplay).permit(:roleplay_cat_id, :title, :scenario, :pic)
    end
end
