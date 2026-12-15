class CharacterPromptsController < ApplicationController
  before_action :set_character_prompt, only: %i[ show edit update destroy ]

  # GET /character_prompts or /character_prompts.json
  def index
    @character_prompts = CharacterPrompt.all
  end

  # GET /character_prompts/1 or /character_prompts/1.json
  def show
  end

  # GET /character_prompts/new
  def new
    @character_prompt = CharacterPrompt.new
  end

  # GET /character_prompts/1/edit
  def edit
  end

  # POST /character_prompts or /character_prompts.json
  def create
    @character_prompt = CharacterPrompt.new(character_prompt_params)

    respond_to do |format|
      if @character_prompt.save
        format.html { redirect_to @character_prompt, notice: "Character prompt was successfully created." }
        format.json { render :show, status: :created, location: @character_prompt }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @character_prompt.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /character_prompts/1 or /character_prompts/1.json
  def update
    respond_to do |format|
      if @character_prompt.update(character_prompt_params)
        format.html { redirect_to @character_prompt, notice: "Character prompt was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @character_prompt }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @character_prompt.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /character_prompts/1 or /character_prompts/1.json
  def destroy
    @character_prompt.destroy!

    respond_to do |format|
      format.html { redirect_to character_prompts_path, notice: "Character prompt was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_character_prompt
      @character_prompt = CharacterPrompt.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def character_prompt_params
      params.require(:character_prompt).permit(:character_id, :user_id, :content)
    end
end
