require 'test/unit'
require_relative './solution'


class SolutionTest < Test::Unit::TestCase
  def setup
      @solution = Solution.new
  end

  def test_fail
      assert_not_nil(@solution, 'solution should not be nil')
  end

  def test_check
    assert_true @solution.check('?vb??', 'bv')
    assert_false @solution.check('??bg?v??', 'v')
  end

  def test_cost
    # rgbrgbrgbr
    assert_equal 3, @solution.cost('rgbrgbrgbr')
    # ?rv
    assert_equal 2, @solution.cost('?rv')
    # o??v???y
    assert_equal 5, @solution.cost('o??v???y')
    # ??bg?v??
    assert_equal 4, @solution.cost('??bg?v??')
    # ??b?????
    assert_equal 1, @solution.cost('??b?????')
    # ???
    assert_equal 1, @solution.cost('???')


    assert_equal 1, @solution.cost('y?')

    assert_equal 3, @solution.cost('ovr')
    assert_equal 1, @solution.cost('?y??y??')
    assert_equal 4, @solution.cost('o?????b')
    assert_equal 1, @solution.cost('????rrr')
    assert_equal 5, @solution.cost('gv??o???')
    assert_equal 3, @solution.cost('b?r')
    assert_equal 7, @solution.cost('gbggv?y?')
    assert_equal 2, @solution.cost('?ob?')
    assert_equal 3, @solution.cost('?????rg')
  end
end
