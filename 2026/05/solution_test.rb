require 'test/unit'
require_relative './solution'


class SolutionTest < Test::Unit::TestCase
  def setup
      @solution = Solution.new
  end

  def test_fail
      assert_not_nil(@solution, 'solution should not be nil')
  end

  def test_parse_cmd
    s = @solution
    assert_equal 2, execute(0, '[2]')
    assert_equal 22, execute(2, '[2]')
    assert_equal 33, execute(22, '[2->3]')
    assert_equal 173, execute(123, '[oct]')
    assert_equal 1, execute(12, '[bksp]')
  end

  def test_cmd_exec
    assert_equal 36, execute(0, '[9]', '[/2]', '[*9]')
    assert_equal 819, execute(0, '[9]', '[*9]', '[9]')
    assert_equal 9999, execute(9999, '[*2]')
  end

  def execute(initial, *commands)
    commands.map { |c| @solution.parse_cmd(c) }
            .inject(initial) { |a, c| c.call(a) }
  end
end
