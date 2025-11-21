class LessonCompletionProjector < Sequent::Projector
  manages_tables EnrollmentRecord

  on LessonCompletion::Events::LessonCompleted do |event|
    create_record(LessonCompletionRecord, 
                  { aggregate_id: event.aggregate_id, 
                    lesson_id: event.lesson_id,
                    user_id: event.student_id,
                    completed_at: Time.now
                  })
  end
end
