require "application_system_test_case"

class RoleplayTasksTest < ApplicationSystemTestCase
  setup do
    @roleplay_task = roleplay_tasks(:one)
  end

  test "visiting the index" do
    visit roleplay_tasks_url
    assert_selector "h1", text: "Roleplay tasks"
  end

  test "should create roleplay task" do
    visit roleplay_tasks_url
    click_on "New roleplay task"

    fill_in "Content", with: @roleplay_task.content
    fill_in "Roleplay", with: @roleplay_task.roleplay_id
    click_on "Create Roleplay task"

    assert_text "Roleplay task was successfully created"
    click_on "Back"
  end

  test "should update Roleplay task" do
    visit roleplay_task_url(@roleplay_task)
    click_on "Edit this roleplay task", match: :first

    fill_in "Content", with: @roleplay_task.content
    fill_in "Roleplay", with: @roleplay_task.roleplay_id
    click_on "Update Roleplay task"

    assert_text "Roleplay task was successfully updated"
    click_on "Back"
  end

  test "should destroy Roleplay task" do
    visit roleplay_task_url(@roleplay_task)
    click_on "Destroy this roleplay task", match: :first

    assert_text "Roleplay task was successfully destroyed"
  end
end
