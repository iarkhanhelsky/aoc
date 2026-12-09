require 'test/unit'
require_relative './solution'


class SolutionTest < Test::Unit::TestCase
  def setup
      @solution = Solution.new
  end

  def test_fail
      assert_not_nil(@solution, 'solution should not be nil')
  end

  def test_cost
    example = "F-7\n|#|\nL-J".split("\n").map(&:chars)
    assert_equal(50104, @solution.cost(example))

    example = [
      'F7F-.....7',
      '|||F..|L..',
      '..||FJL-..',
      '...LJF-..J',
      'L..7#L..-7',
      'F..JF-.F7|',
      '|F7#L..|||',
      '|||F...JLJ',
      '||||..---7',
      'LJLJL----J'
    ].map(&:chars)

    assert_equal 1853455, @solution.cost(example)
  end

  def test_00
    restored = [
      'F-7#F7',
      'L.....',
      'F..JF.',
      'L..7..',
      'F.....',
      'L-J#LJ',
    ]

    restored = restored.map(&:chars)
    assert_equal restored, @solution.recover(IO.read('00.txt').split("\n").map(&:chars))

    assert_equal 290521, @solution.estimate(IO.read('00.txt').split("\n"))
  end

  def test_01
    restored = [
      'F7F-.....7',
      '|||F..|L..',
      '..||FJL-..',
      '...LJF-..J',
      'L..7#L..-7',
      'F..JF-.F7|',
      '|F7#L..|||',
      '|||F...JLJ',
      '||||..---7',
      'LJLJL----J'
    ]

    restored = restored.map(&:chars)
    assert_equal restored, @solution.recover(IO.read('01.txt').split("\n").map(&:chars))


    assert_equal 1853455, @solution.estimate(IO.read('01.txt').split("\n"))
  end
end
