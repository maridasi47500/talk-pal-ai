class DescriptionsController < ApplicationController
  before_action :set_description, only: %i[ show edit update destroy ]

  # GET /descriptions or /descriptions.json
  def index
    @descriptions = Description.all
  end

  # GET /descriptions/1 or /descriptions/1.json
  def show
  end

  # GET /descriptions/new
  def new
    @description = Description.new
  end

  # GET /descriptions/1/edit
  def edit
  end

  # POST /descriptions or /descriptions.json
  def create
    @description = Description.new(description_params)

    respond_to do |format|
      if @description.save
        format.html { redirect_to @description, notice: "Description was successfully created." }
        format.json { render :show, status: :created, location: @description }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @description.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /descriptions/1 or /descriptions/1.json
  def update
    respond_to do |format|
      if @description.update(description_params)
        format.html { redirect_to @description, notice: "Description was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @description }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @description.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /descriptions/1 or /descriptions/1.json
  def destroy
    @description.destroy!

    respond_to do |format|
      format.html { redirect_to descriptions_path, notice: "Description was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_description
      @description = Description.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def description_params
      params.require(:description).permit(:photo_id, :content, :user_id)
    end
end
