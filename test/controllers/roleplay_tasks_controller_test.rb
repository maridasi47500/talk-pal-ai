require "test_helper"

class RoleplayTasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @roleplay_task = roleplay_tasks(:one)
  end

  test "should get index" do
    get roleplay_tasks_url
    assert_response :success
  end

  test "should get new" do
    get new_roleplay_task_url
    assert_response :success
  end

  test "should create roleplay_task" do
    assert_difference("RoleplayTask.count") do
      post roleplay_tasks_url, params: { roleplay_task: { content: @roleplay_task.content, roleplay_id: @roleplay_task.roleplay_id } }
    end

    assert_redirected_to roleplay_task_url(RoleplayTask.last)
  end

  test "should show roleplay_task" do
    get roleplay_task_url(@roleplay_task)
    assert_response :success
  end

  test "should get edit" do
    get edit_roleplay_task_url(@roleplay_task)
    assert_response :success
  end

  test "should update roleplay_task" do
    patch roleplay_task_url(@roleplay_task), params: { roleplay_task: { content: @roleplay_task.content, roleplay_id: @roleplay_task.roleplay_id } }
    assert_redirected_to roleplay_task_url(@roleplay_task)
  end

  test "should destroy roleplay_task" do
    assert_difference("RoleplayTask.count", -1) do
      delete roleplay_task_url(@roleplay_task)
    end

    assert_redirected_to roleplay_tasks_url
  end
end
