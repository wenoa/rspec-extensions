require "stringio"
require "rspec/core/sandbox"

RSpec.describe("RspecExtensions::NumberedDocumentation") {
  def run_suite(&)
    output = StringIO.new
    RSpec::Core::Sandbox.sandboxed { |config|
      config.add_formatter(RspecExtensions::NumberedDocumentation, output)
      RSpec.describe("Order", &)
      groups = RSpec.world.ordered_example_groups
      config.reporter.report(RSpec.world.example_count(groups)) { |reporter|
        groups.each { |group| group.run(reporter) }
      }
    }
    output.string
  end

  it("prints a passing example with its position and the total of the suite") {
    output = run_suite {
      it("can be cancelled") { expect(1).to(eq(1)) }
    }

    expect(output).to(start_with("\nOrder\n  1/1 can be cancelled\n"))
  }

  it("numbers an example in a nested group by its position in the whole suite") {
    output = run_suite {
      it("can be cancelled") { expect(1).to(eq(1)) }
      context("when delivered") {
        it("reduces the stock") { expect(1).to(eq(1)) }
      }
    }

    expect(output).to(start_with("\nOrder\n  1/2 can be cancelled\n  when delivered\n    2/2 reduces the stock\n"))
  }

  it("prints a failing example with its position, marked as RSpec's documentation formatter marks it") {
    output = run_suite {
      it("can be delivered") { expect(1).to(eq(2)) }
    }

    expect(output).to(start_with("\nOrder\n  1/1 can be delivered (FAILED - 1)\n"))
  }

  it("prints a pending example with its position, marked as RSpec's documentation formatter marks it") {
    output = run_suite {
      xit("calculates the shipping cost") { expect(1).to(eq(1)) }
    }

    expect(output).to(start_with("\nOrder\n  1/1 calculates the shipping cost (PENDING: Temporarily skipped with xit)\n"))
  }
}
