module Enrollment
  class Enrollment < Sequent::AggregateRoot
    def initialize(command)
      super(command.aggregate_id)
      apply Events::CourseEnrolled, course_id: command.course_id, student_id: command.student_id
    end

    on Events::CourseEnrolled do |event|
      @course_id = event.course_id
      @student_id = event.student_id
    end
  end
end
