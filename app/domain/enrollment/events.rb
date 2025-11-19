module Enrollment
  module Events
    class CourseEnrolled < Sequent::Event
      attrs course_id: Integer, student_id: Integer
    end
  end
end
