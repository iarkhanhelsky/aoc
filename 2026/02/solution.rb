class Solution
  def run(lines)
    distances = distances('roygbv')
    yield lines.map { |l| travel(l, distances) }
    puts '---'
    yield lines.map { |l| travel2(l, distances) }
  end

  def travel(prog, distances)
    (['r'] + prog.chars).each_cons(2)
                        .map { |i, j| distances[i + j] }
                        .sum
  end

  def travel2(prog, distances)
    p_chars = prog.chars.tally

    s = 0
    c = 'r'
    until p_chars.empty?
      c0 = p_chars.keys.max_by { |k| distances[c + k] }
      s += distances[c + c0]
      s += (p_chars[c0] - 1) * distances[c0 + c0] if p_chars[c0] > 1
      p_chars.delete(c0)

      c = c0
    end

    s
  end

  def distances(waypoints)
    dist = {}

    waypoints.size.times do |i|
      waypoints.size.times do |j|
        k = waypoints[i] + waypoints[j]
        dist[k] = (j - i + waypoints.size - 1) % waypoints.size + 1
      end
    end

    dist
  end
end
