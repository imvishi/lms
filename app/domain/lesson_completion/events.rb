module LessonCompletion
  module Events
    class LessonCompleted < Sequent::Event
      attrs lesson_id: Integer, student_id: Integer
    end
  end
end
