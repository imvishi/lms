class CoursesController < ApplicationController
  include Paginatable

  sortable :title, :description, :created_at, :updated_at

  before_action :set_course, only: [:show, :update, :destroy, :enroll]

  before_action :set_user, only: [:enroll]

  def index
    @q = Course.ransack(params[:q])
    @courses = paginated_and_sorted(@q.result)
    render json: {
      courses: CourseSerializer.new(@courses).serializable_hash,
      pagination: {
        current_page: @courses.current_page,
        next_page: @courses.next_page,
        prev_page: @courses.prev_page,
        total_pages: @courses.total_pages,
        total_count: @courses.total_count
      }
    }, status: :ok
  end

  def show
    if @course
      render json: CourseSerializer.new(@course).serializable_hash, status: :ok
    else
      render json: { error: 'Course not found' }, status: :not_found
    end
  end

  def create
    @course = Course.new(course_params)
    if @course.save
      # ideally we need to do this as background job
      Reco::CourseApi.create_course({id: @course.id, title: @course.title})
      render json: CourseSerializer.new(@course).serializable_hash, status: :created
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @course.update(course_params)
      # ideally we need to do this as background job
      Reco::CourseApi.update_course({id: @course.id, title: @course.title}, @course.id)
      render json: CourseSerializer.new(@course).serializable_hash, status: :ok
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @course.destroy
      # ideally we need to do this as background job
      Reco::CourseApi.delete_course(@course.id)
      render json: { success: 'Deleted Successfully'}, status: :ok
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def enroll
    enrollment = EnrollmentRecord.find_by(user_id: enroll_course_params[:user_id], 
                                          course_id: @course.id
                                          )
    if enrollment
      render json: { error: 'user already enrolled' }, status: :unprocessable_entity
      return
    end

    command = Enrollment::Commands::EnrollToCourse.new(
      aggregate_id: Sequent.new_uuid,
      course_id: @course.id,
      student_id: enroll_course_params[:user_id]
    )
    Sequent.command_service.execute_commands(command)
    Reco::CourseApi.enroll_to_course(@course.id, enroll_course_params[:user_id])
    render json: { success: 'Enrolled Successfully' }, status: :ok
  rescue Sequent::Core::CommandNotValid => e
    render json: {error: e.message}, status: :unprocessable_entity
  end

  private

  def enroll_course_params
    params.permit(:user_id, :id)
  end

  def set_user
    @user = User.find(enroll_course_params[:user_id])
  end

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :description)
  end
end