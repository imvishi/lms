module LessonCompletion
  module Commands
    class LessonComplete < Sequent::Command
      attrs lesson_id: Integer, student_id: Integer
      validates :lesson_id, presence: true
      validates :student_id, presence: true
    end
  end
end
