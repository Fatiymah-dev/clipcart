require "test_helper"

class ProjectsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client = User.create!(name: "Client", email_address: "client@example.com", password: "password", role: :client)
    @pm = User.create!(name: "PM", email_address: "pm@example.com", password: "password", role: :project_manager)
    @video_type = VideoType.create!(name: "Type", price: 100, format: "MP4", descrption: "Description", video_url: "http://example.com/video.mp4")
    @project = Project.create!(
      name: "Test Project",
      status: "in_progress",
      footage_url: "http://example.com/footage.mp4",
      client: @client,
      project_manager: @pm
    )
    login_as(@client)
  end

  def login_as(user)
    session = user.sessions.create!(user_agent: "TestAgent", ip_address: "127.0.0.1")
    Current.session = session
    Current.user = user
  end

  test "should get index" do
    get projects_url
    assert_response :success
  end

  test "should get new as client" do
    get new_project_url
    assert_response :success
  end

  test "should create project and videos as client" do
    assert_difference(["Project.count", "Video.count"]) do
      post projects_url, params: {
        project: {
          name: "New Project",
          footage_url: "http://example.com/footage2.mp4"
        },
        video_type_ids: [@video_type.id]
      }
    end
    assert_redirected_to projects_path
    assert_equal "Project ordered successfully!", flash[:notice]
  end

  test "should show project" do
    get project_url(@project)
    assert_response :success
  end

  test "should get edit" do
    get edit_project_url(@project)
    assert_response :success
  end

  test "should update project" do
    patch project_url(@project), params: { project: { name: "Updated Name" } }
    assert_redirected_to projects_path
  end

  test "should destroy project" do
    assert_difference("Project.count", -1) do
      delete project_url(@project)
    end
    assert_redirected_to projects_url
  end
end
