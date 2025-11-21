# frozen_string_literal: true
class LessonCompletionRecord < Sequent::ApplicationRecord
  belongs_to :user, class_name: 'User', foreign_key: 'user_id'
  belongs_to :lesson, class_name: 'Lesson', foreign_key: 'lesson_id'
end
