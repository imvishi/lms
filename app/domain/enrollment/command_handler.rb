module Enrollment
  class CommandHandler < Sequent::CommandHandler
    on Commands::EnrollToCourse do |command|
      repository.add_aggregate Enrollment.new(command)
    end
  end
end
