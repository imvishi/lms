module Enrollment
  module Commands
    class EnrollToCourse < Sequent::Command
      attrs course_id: Integer, student_id: Integer
      validates :course_id, presence: true
      validates :student_id, presence: true
    end
  end
end
