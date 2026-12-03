require 'test/unit'
require_relative './solution'


class SolutionTest < Test::Unit::TestCase
  def setup
      @solution = Solution.new
  end

  def test_fail
      assert_not_nil(@solution, 'solution should not be nil')
  end

  # def test_rt_check
  #   grid = Grid.from_lines(IO.read('06.txt').split("\n"))
  #   assert_equal 7, grid.size
  #   assert_true @solution.sqr_rt_check(0, 1, 4, 1, grid)
  #   assert_false @solution.sqr_rt_check(0, 2, 1, 0, grid)


  #   grid = Grid.from_lines(IO.read('01.txt').split("\n"))
  #   assert_equal 5, grid.size
  #   assert_true @solution.sqr_rt_check(0, 0, 5, 0, grid)
  #   assert_false @solution.sqr_rt_check(0, 0, 5, 1, grid)
  # end

  # def test_06
  #   ans = []
  #   @solution.run(IO.read('06.txt').split("\n")) { |a| ans << a }
  #   assert_equal [0, 6], ans
  # end

  def test_05
    ans = []
    lines = IO.read('05.txt').split("\n")
    grid = Grid.from_lines(lines)

    assert_true @solution.sqr_rt_check(0, 0, 4, 2, grid)

    @solution.run(lines) { |a| ans << a }
    assert_equal [0, 1], ans
  end
end
