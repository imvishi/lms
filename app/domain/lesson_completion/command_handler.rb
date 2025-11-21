module LessonCompletion
  class CommandHandler < Sequent::CommandHandler
    on Commands::LessonComplete do |command|
      repository.add_aggregate LessonCompletion.new(command)
    end
  end
end
