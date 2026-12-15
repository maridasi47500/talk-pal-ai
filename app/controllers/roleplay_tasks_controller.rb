class RoleplayTasksController < ApplicationController
  before_action :set_roleplay_task, only: %i[ show edit update destroy ]

  # GET /roleplay_tasks or /roleplay_tasks.json
  def index
    @roleplay_tasks = RoleplayTask.all
  end

  # GET /roleplay_tasks/1 or /roleplay_tasks/1.json
  def show
  end

  # GET /roleplay_tasks/new
  def new
    @roleplay_task = RoleplayTask.new
  end

  # GET /roleplay_tasks/1/edit
  def edit
  end

  # POST /roleplay_tasks or /roleplay_tasks.json
  def create
    @roleplay_task = RoleplayTask.new(roleplay_task_params)

    respond_to do |format|
      if @roleplay_task.save
        format.html { redirect_to @roleplay_task, notice: "Roleplay task was successfully created." }
        format.json { render :show, status: :created, location: @roleplay_task }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @roleplay_task.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /roleplay_tasks/1 or /roleplay_tasks/1.json
  def update
    respond_to do |format|
      if @roleplay_task.update(roleplay_task_params)
        format.html { redirect_to @roleplay_task, notice: "Roleplay task was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @roleplay_task }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @roleplay_task.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /roleplay_tasks/1 or /roleplay_tasks/1.json
  def destroy
    @roleplay_task.destroy!

    respond_to do |format|
      format.html { redirect_to roleplay_tasks_path, notice: "Roleplay task was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_roleplay_task
      @roleplay_task = RoleplayTask.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def roleplay_task_params
      params.require(:roleplay_task).permit(:roleplay_id, :content)
    end
end
