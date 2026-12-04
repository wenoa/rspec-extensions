require "rspec/core/formatters/documentation_formatter"

module RspecExtensions
  class NumberedDocumentation < RSpec::Core::Formatters::DocumentationFormatter
    RSpec::Core::Formatters.register(self)

    def start(notification)
      super
      @total = notification.count
      @position = 0
    end

    def example_started(notification)
      super
      @position += 1
    end

    private

    def passed_output(example)
      numbered(super)
    end

    def failure_output(example)
      numbered(super)
    end

    def pending_output(example, message)
      numbered(super)
    end

    def numbered(line)
      line.sub(current_indentation, "#{current_indentation}#{@position}/#{@total} ")
    end
  end
end
