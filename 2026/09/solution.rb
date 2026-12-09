class Solution
  COSTS = {
    "|" =>  2,
    "-" =>  3,
    "F" =>  5,
    "7" =>  7,
    "L" =>  11,
    "J" =>  13,
    '.' => 0,
    '#' => 0,
  }

  def run(lines)
    yield estimate(lines)
  end

  def recover(grid)
    unknowns = []

    h = grid.size
    w = grid[0].size

    h.times do |i|
      w.times do |j|
        unknowns << [i, j] if grid[i][j] == '.'
      end
    end

    sz = 0

    rules = {
      [-1, 0] => {
        '#' => ['F', '7', '-'],
        'J' => ['F', '7', '-'],
        '-' => ['F', '7', '-'],
        'F' => ['J', 'L', '|'],
        '|' => ['J', 'L', '|'],
        '7' => ['J', 'L', '|'],
        'L' => ['F', '7', '-']

      },
      [1, 0] => {
        '#' => ['J', 'L', '-'],
        'J' => ['F', '7', '|'],
        '-' => ['J', 'L', '-'],
        'F' => ['J', 'L', '-'],
        '|' => ['F', '7', '|'],
        '7' => ['J', 'L', '-'],
        'L' => ['F', '7', '|']
      },
      [0, -1] => {
        '#' => ['F', 'L', '|'],
        'F' => ['-', '7', 'J'],
        'J' => ['|', 'F', 'L'],
        '|' => ['|', 'F', 'L'],
        '-' => ['-', '7', 'J'],
        'L' => ['-', '7', 'J'],
        '7' => ['|', 'F', 'L']
      },
      [0, 1] => {
        '#' => ['J', '7', '|'],
        'F' => ['J', '7', '|'],
        'J' => ['-', 'F', 'L'],
        '|' => ['J', '7', '|'],
        '-' => ['-', 'F', 'L'],
        'L' => ['J', '7', '|'],
        '7' => ['-', 'F', 'L']
      }
    }

    while unknowns.size != sz
      sz = unknowns.size

      unknowns.each do |i0, j0|
        candidates = ['|', '-', 'F', '7', 'L', 'J']
        [[-1, 0], [1, 0], [0, -1], [0, 1]].map do |di, dj|
          i = di + i0
          j = dj + j0

          c = check_bounds(i, j, h, w) ? grid[i][j] : '#'
          next if c == '.'

          candidates &= rules[[di, dj]][c]
        end

        if candidates.size == 1
          grid[i0][j0] = candidates.first
          unknowns.delete([i0, j0])
        end
      end
    end

    grid
  end

  def check_bounds(i0, j0, h, w)
    !(i0 < 0 || j0 < 0 || i0 >= h || j0 >= w)
  end

  def estimate(lines)
    grid = lines.map(&:chars)
    cost(recover(grid))
  end

  def cost(grid)
    total = 0
    grid.size.times do |i|
      grid[i].size.times do |j|
        total += COSTS[grid[i][j]] * (1 + i + j * 1000)
      end
    end

    total
  end
end
