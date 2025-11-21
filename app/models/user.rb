class User < ApplicationRecord
  validates :firstname, presence: true
  validates :lastname, presence: true
  validates :email, presence: true, uniqueness: true

  has_many :lesson_completion_records, 
    class_name: 'LessonCompletionRecord', 
    foreign_key: 'user_id'
  
  has_many :enrolled_records,
    class_name: 'EnrollmentRecord',
    foreign_key: 'user_id'
end
