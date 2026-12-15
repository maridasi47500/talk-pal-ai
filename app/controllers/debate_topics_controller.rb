class DebateTopicsController < ApplicationController
  before_action :set_debate_topic, only: %i[ show edit update destroy ]

  # GET /debate_topics or /debate_topics.json
  def index
    @debate_topics = DebateTopic.all
  end

  # GET /debate_topics/1 or /debate_topics/1.json
  def show
  end

  # GET /debate_topics/new
  def new
    @debate_topic = DebateTopic.new
  end

  # GET /debate_topics/1/edit
  def edit
  end

  # POST /debate_topics or /debate_topics.json
  def create
    @debate_topic = DebateTopic.new(debate_topic_params)

    respond_to do |format|
      if @debate_topic.save
        format.html { redirect_to @debate_topic, notice: "Debate topic was successfully created." }
        format.json { render :show, status: :created, location: @debate_topic }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @debate_topic.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /debate_topics/1 or /debate_topics/1.json
  def update
    respond_to do |format|
      if @debate_topic.update(debate_topic_params)
        format.html { redirect_to @debate_topic, notice: "Debate topic was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @debate_topic }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @debate_topic.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /debate_topics/1 or /debate_topics/1.json
  def destroy
    @debate_topic.destroy!

    respond_to do |format|
      format.html { redirect_to debate_topics_path, notice: "Debate topic was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_debate_topic
      @debate_topic = DebateTopic.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def debate_topic_params
      params.require(:debate_topic).permit(:title, :pic)
    end
end
