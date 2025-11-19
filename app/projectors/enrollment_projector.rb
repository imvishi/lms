class EnrollmentProjector < Sequent::Projector
  manages_tables EnrollmentRecord

  on Enrollment::Events::CourseEnrolled do |event|
    create_record(EnrollmentRecord, 
                  { aggregate_id: event.aggregate_id, 
                    course_id: event.course_id,
                    user_id: event.student_id
                  })
  end
end
