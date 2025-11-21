class CreateLessonCompletion < ActiveRecord::Migration[8.1]
  def change
    Sequent::Support::Database.with_search_path(Sequent.configuration.view_schema_name) do
      create_table :lesson_completion_records, id: :uuid, primary_key: :aggregate_id do |t|
        t.bigint :user_id
        t.bigint :lesson_id
        t.datetime :completed_at
        t.timestamps
      end
    end
  end
end
