require 'matrix'

class Solution
  def run(lines)
    connections = read(lines)
    milestones = ['1', '2', '3', '2026', '7']
    chebyshev = {}
    layers = 0
    while connections.size > 1
      layers += 1
      shave(connections)

      milestones.dup.each do |m|
        next if connections[m]

        chebyshev[m] = layers
        milestones.delete(m)
      end

    end

    chebyshev = chebyshev.map { |k, v| { k => layers - v + 1 } }.inject({}, &:merge)
    center = connections.keys.first
    yield " I| center: #{center}"

    connections = read(lines)
    [
      [{ '1' => [11, 20], '2' => [10, 22], '3' => [12, 20] }, '7'],
      [{ '1' => [47, 30], '2' => [29, 59], '3' => [56, 35] }, '2026']
    ].each do |prereq, key|
      next unless connections.key?(key)

      position = align(connections, prereq, key, chebyshev, center)
      results = position.map{ |v| v.join(',') }.join(' ')
      results = '-' if position.empty?
      yield "II| #{key.rjust(6, ' ')}: #{results}"
    end
  end

  def read(lines)
    connections = {}
    lines.each do |l|
      v, c = l.split('-')
      c.split(',').each { |c0| put(connections, v, c0) }
    end

    connections
  end

  def put(connections, v1, v2)
    connections[v1] = (connections[v1] || []) + [v2]
    connections[v2] = (connections[v2] || []) + [v1]
  end

  def remove(connections, key)
    neighbours = connections.delete(key)
    return unless neighbours

    neighbours.each { |n| connections[n].delete(key) }
  end

  def shave(connections)
    outer_layer = connections.select { |k, v| v.size < 4 }
    outer_layer.each_key { |k| remove(connections, k) }
  end


  def align(connections, prereq, target, chebyshev, center)
    candidates = {}
    [*prereq.keys, target].each do |p|
      next unless chebyshev.key?(p)

      mdc = paths(connections, center, p)
      chc = chebyshev[p]
      dc = mdc - chc

      candidates[p] = [
        [chc, dc], [chc, -dc], [-chc, dc], [-chc, -dc],
        [dc, chc], [dc, -chc], [-dc, chc], [-dc, -chc]
      ]
    end

    a, b, c = *prereq.keys
    t = target

    md_expect = [[a, b], [a, c], [b, c], [a, t], [b, t], [c, t]].map { |p| paths(connections, *p) }
    ed_ab, ed_ac, ed_bc = *[[a, b], [a, c], [b, c]].map { |x, y| edist(*prereq[x], *prereq[y]) }

    valid = candidates[a].product(candidates[b], candidates[c], candidates[t]).filter_map do |p_a, p_b, p_c, p_t|
      md_p = [[p_a, p_b], [p_a, p_c], [p_b, p_c], [p_a, p_t], [p_b, p_t], [p_c, p_t]].map { |i, j| mdist(*i, *j) }
      next unless md_p == md_expect

      # verify ratios in grid and euclidian coords
      s_ab = ed_ab / edist(*p_a, *p_b)
      s_ac = ed_ac / edist(*p_a, *p_c)
      s_bc = ed_bc / edist(*p_b, *p_c)

      next if (s_ab - s_ac).abs > 1e-4 || (s_ab - s_bc).abs > 1e-4

      { a => p_a, b => p_b, c => p_c, t => p_t }
    end

    valid.uniq.inject(Set.new) do |final, grid|
      g_a, g_b, g_c, g_t = *grid.values_at(a, b, c, t).map { |p| Vector[*p] }
      e_a, e_b, e_c = *prereq.values_at(a, b, c).map { |p| Vector[*p] }

      e_mat = Matrix.columns([e_b - e_a, e_c - e_a])
      g_mat = Matrix.columns([g_b - g_a, g_c - g_a])
      transform = e_mat * g_mat.inv

      e_t = e_a + transform * (g_t - g_a)

      final + [e_t.to_a.map(&:to_i)]
    end
  end

  def mdist(i1, j1, i2, j2)
    (i1 - i2).abs + (j1 - j2).abs
  end

  def edist(x1, y1, x2, y2)
    Math.hypot(x1 - x2, y1 - y2)
  end

  def paths(connections, start, finish)
    queue = [start]
    score = {start => 0}

    while !queue.empty?
      n = queue.shift

      break if finish == n
      next unless connections[n]

      connections[n].each do |n1|
        s = score[n] + 1
        next if score.key?(n1) && score[n1] <= s

        queue << n1
        score[n1] = s
      end
    end

    score[finish]
  end
end
