class Solution
  def run(lines)
    distances = distances('roygbv')
    yield lines.map { |l| travel(l, distances) }
    puts '---'
    yield lines.map { |l| travel2(l, distances) }
  end

  def travel(prog, distances)
    prog = 'r' + prog
    i = 0
    s = 0
    while i < prog.size - 1
      k = prog[i] + prog[i + 1]
      s += distances[k]
      i += 1
    end

    s
  end

  def travel2(prog, distances)
    p_chars = prog.chars
    c = 'r'
    s = 0

    while p_chars.size > 0
      n = p_chars.max_by { |c0| distances[c + c0] }
      s += distances[c + n]
      p_chars.delete_at(p_chars.index(n))
      c = n
    end

    s
  end

  def distances(waypoints)
    dist = {}

    waypoints.size.times do |i|
      waypoints.size.times do |j|
        k = waypoints[i] + waypoints[j]

        dist[k] = j <= i ? (j - i + 6) : j - i
      end
    end

    dist
  end
end
