class OpinionCommentsController < ApplicationController
  before_action :set_opinion_comment, only: %i[ show edit update destroy ]

  # GET /opinion_comments or /opinion_comments.json
  def index
    @opinion_comments = OpinionComment.all
  end

  # GET /opinion_comments/1 or /opinion_comments/1.json
  def show
  end

  # GET /opinion_comments/new
  def new
    @opinion_comment = OpinionComment.new
  end

  # GET /opinion_comments/1/edit
  def edit
  end

  # POST /opinion_comments or /opinion_comments.json
  def create
    @opinion_comment = OpinionComment.new(opinion_comment_params)

    respond_to do |format|
      if @opinion_comment.save
        format.html { redirect_to @opinion_comment, notice: "Opinion comment was successfully created." }
        format.json { render :show, status: :created, location: @opinion_comment }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @opinion_comment.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /opinion_comments/1 or /opinion_comments/1.json
  def update
    respond_to do |format|
      if @opinion_comment.update(opinion_comment_params)
        format.html { redirect_to @opinion_comment, notice: "Opinion comment was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @opinion_comment }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @opinion_comment.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /opinion_comments/1 or /opinion_comments/1.json
  def destroy
    @opinion_comment.destroy!

    respond_to do |format|
      format.html { redirect_to opinion_comments_path, notice: "Opinion comment was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_opinion_comment
      @opinion_comment = OpinionComment.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def opinion_comment_params
      params.require(:opinion_comment).permit(:opinion_id, :content)
    end
end
