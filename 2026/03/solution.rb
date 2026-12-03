require_relative '../lib/grid'

class Solution
  def run(lines)
    grid = Grid.from_lines(lines)

    sum1 = 0
    sum2 = 0
    h = grid.size
    w = grid[0].size
    h.times do |i|
      w.times do |j|
        sum1 += count_squares(i, j, grid, h, w) { |i, j, d, g| sqr(i, j, d, g) }
        sum2 += count_squares(i, j, grid, h, w) { |i, j, d, g| sqr_rt(i, j, d, g) }
      end
    end

    yield sum1
    yield sum2
  end

  def count_squares(i, j, grid, h, w)
    mx = [h - i, w - j].min
    mx.times.map { |d| yield i, j, d, grid }.sum
  end

  def sqr(i, j, d, grid)
    if d == 0
      0
    elsif grid[i][j] == '#' &&
          grid[i + d][j] == '#' &&
          grid[i][j + d] == '#' &&
          grid[i + d][j + d] == '#'
      1
    else
      0
    end
  end

  def sqr_rt(i, j, d, grid)
    (0..d - 1).count { |d0| sqr_rt_check(i, j, d, d0, grid) }
  end

  def sqr_rt_check(i, j, d, d0, grid)
    i0 = i
    j0 = j + d0

    i1 = i + d0
    j1 = j + d

    i2 = i + d
    j2 = j + d - d0

    i3 = i + d - d0
    j3 = j

    return false if i1 == i2 && j1 == j2

    grid[i0][j0] == '#' &&
      grid[i1][j1] == '#' &&
      grid[i2][j2] == '#' &&
      grid[i3][j3] == '#'
  end
end
