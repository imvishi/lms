class LessonsController < ApplicationController
  include Paginatable
  
  sortable :title, :position, :created_at, :updated_at

  before_action :set_course
  before_action :set_lesson, only: [:show, :update, :destroy]
  
  def index
    @q = @course.lessons.ransack(params[:q])
    @lessons = paginated_and_sorted(@q.result)
    render json: {
      lessons: LessonSerializer.new(@lessons).serializable_hash,
      pagination: {
        current_page: @lessons.current_page,
        next_page: @lessons.next_page,
        prev_page: @lessons.prev_page,
        total_pages: @lessons.total_pages,
        total_count: @lessons.total_count
      }
    }, status: :ok
  end

  def show
    if @lesson
      render json: LessonSerializer.new(@lesson).serializable_hash, status: :ok
    else
      render json: { error: 'Lesson not found' }, status: :not_found
    end
  end

  def create
    @lesson = @course.lessons.build(lesson_params)
    if @lesson.save
      render json: LessonSerializer.new(@lesson).serializable_hash, status: :created
    else
      render json: { errors: @lesson.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @lesson.update(lesson_params)
      render json: LessonSerializer.new(@lesson).serializable_hash, status: :ok
    else
      render json: { errors: @lesson.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @lesson.destroy
      render json: { success: 'Deleted Successfully'}, status: :ok
    else
      render json: { errors: @lesson.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def complete
    enrollment = EnrollmentRecord.find_by(user_id: params[:user_id], course_id: @course.id)

    unless enrollment
      render json: {errors: 'user not enrolled for the course'}, status: :unprocessable_entity
    end
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_lesson
    @lesson = @course.lessons.find(params[:id])
  end

  # Adjust permitted params to match your Lesson model attributes
  def lesson_params
    params.require(:lesson).permit(:title, :content, :position, :course_id)
  end
end