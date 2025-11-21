module LessonCompletion
  class LessonCompletion < Sequent::AggregateRoot
    def initialize(command)
      super(command.aggregate_id)
      apply Events::LessonCompleted, lesson_id: command.lesson_id, student_id: command.student_id
    end

    on Events::LessonCompleted do |event|
      @lesson_id = event.lesson_id
      @student_id = event.student_id
    end
  end
end
