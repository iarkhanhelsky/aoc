class Solution
  WAYPOINTS = 'roygbv'
  def run(lines)
    yield lines.map { |l| travel(l) }
    puts '---'
    yield lines.map { |l| travel2(l) }
  end

  def travel(prog)
    (['r'] + prog.chars).map { |c| WAYPOINTS.index(c) }
                        .each_cons(2)
                        .map { |i, j| dist(i, j) }
                        .sum
  end

  def travel2(prog)
    p_chars = prog.chars.map { |c| WAYPOINTS.index(c) }.tally

    s = 0
    c = WAYPOINTS.index('r')
    until p_chars.empty?
      c0 = p_chars.keys.max_by { |k| dist(c, k) }
      s += dist(c, c0)
      s += (p_chars[c0] - 1) * dist(c0, c0) if p_chars[c0] > 1
      p_chars.delete(c0)

      c = c0
    end

    s
  end

  def dist(i, j)
    (j - i + WAYPOINTS.size - 1) % WAYPOINTS.size + 1
  end
end
