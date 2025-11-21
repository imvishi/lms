class UserStatsQuery
  def self.call(user_id)

  enrolled_course_ids = EnrollmentRecord.where(user_id: user_id).pluck(:course_id).uniq
  return [] if enrolled_course_ids.empty?

  completed_counts = LessonCompletionRecord.joins(:lesson)
                                           .where(user_id: user_id, lessons: { course_id: enrolled_course_ids })
                                           .group('lessons.course_id')
                                           .count
  courses_data = Course.includes(:lessons)
                         .where(id: enrolled_course_ids)
                         .order(:title)

  courses_data.map do |course|
      # Get total lessons from the loaded association
      total_lessons = course.lessons.size
      
      # Get the completed count from the pre-calculated hash (Step 2)
      completed_lessons = completed_counts[course.id] || 0
      {
        course_name: course.title,
        total_lessons: total_lessons,
        completed_lesson: completed_lessons
      }
    end
  end
end
