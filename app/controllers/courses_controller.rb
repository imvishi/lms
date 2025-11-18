class CoursesController < ApplicationController
  include Paginatable

  sortable :title, :description, :created_at, :updated_at

  before_action :set_course, only: [:show, :update, :destroy]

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
      render json: CourseSerializer.new(@course).serializable_hash, status: :created
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @course.update(course_params)
      render json: CourseSerializer.new(@course).serializable_hash, status: :ok
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @course.destroy
      render json: { success: 'Deleted Successfully'}, status: :ok
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_course
    @course = Course.find_by(id: params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :description)
  end
end