class MasterpiecesController < ApplicationController
  before_action :set_masterpiece, only: %i[ show edit update destroy ]

  # GET /masterpieces or /masterpieces.json
  def index
    @masterpieces = Masterpiece.all
  end

  # GET /masterpieces/1 or /masterpieces/1.json
  def show
  end

  # GET /masterpieces/new
  def new
    @masterpiece = Masterpiece.new
  end

  # GET /masterpieces/1/edit
  def edit
  end

  # POST /masterpieces or /masterpieces.json
  def create
    @masterpiece = Masterpiece.new(masterpiece_params)

    respond_to do |format|
      if @masterpiece.save
        format.html { redirect_to @masterpiece, notice: "Masterpiece was successfully created." }
        format.json { render :show, status: :created, location: @masterpiece }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @masterpiece.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /masterpieces/1 or /masterpieces/1.json
  def update
    respond_to do |format|
      if @masterpiece.update(masterpiece_params)
        format.html { redirect_to @masterpiece, notice: "Masterpiece was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @masterpiece }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @masterpiece.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /masterpieces/1 or /masterpieces/1.json
  def destroy
    @masterpiece.destroy!

    respond_to do |format|
      format.html { redirect_to masterpieces_path, notice: "Masterpiece was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_masterpiece
      @masterpiece = Masterpiece.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def masterpiece_params
      params.require(:masterpiece).permit(:character_id, :title, :pic, :url, :piece_type)
    end
end
