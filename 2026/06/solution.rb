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
    connections.each_key do |k|
      values = connections[k]
      next unless values.include?(key)
      values.delete(key)
    end

    connections.delete(key)
  end

  def shave(connections)
    outer_layer = connections.select { |k, v| v.size < 4 }
    outer_layer.each_key { |k| remove(connections, k) }
  end


  def align(connections, prereq, target, chebyshev, center)
    candidates = {}
    [*prereq.keys, target].each do |p|
      next unless chebyshev.key?(p)

      mdc = paths(connections, center, p).first
      chc = chebyshev[p]
      dc = mdc - chc

      candidates[p] = [
        [chc, dc], [chc, -dc], [-chc, dc], [-chc, -dc],
        [dc, chc], [dc, -chc], [-dc, chc], [-dc, -chc]
      ]
    end

    a, b, c = *prereq.keys
    t = target
    md_ab = paths(connections, a, b).first
    md_ac = paths(connections, a, c).first
    md_bc = paths(connections, b, c).first

    md_at = paths(connections, a, t).first
    md_bt = paths(connections, b, t).first
    md_ct = paths(connections, c, t).first


    ed_ab = edist(*prereq[a], *prereq[b])
    ed_ac = edist(*prereq[a], *prereq[c])
    ed_bc = edist(*prereq[b], *prereq[c])

    valid = []
    candidates[a].each do |p_a|
      candidates[b].each do |p_b|
        next unless mdist(*p_a, *p_b) == md_ab

        candidates[c].each do |p_c|
          next unless mdist(*p_a, *p_c) == md_ac
          next unless mdist(*p_b, *p_c) == md_bc

          candidates[t].each do |p_t|
            next unless mdist(*p_a, *p_t) == md_at
            next unless mdist(*p_b, *p_t) == md_bt
            next unless mdist(*p_c, *p_t) == md_ct

            # verify ratios in grid and euclidian coords
            s_ab = ed_ab / edist(*p_a, *p_b)
            s_ac = ed_ac / edist(*p_a, *p_c)
            s_bc = ed_bc / edist(*p_b, *p_c)

            next if (s_ab - s_ac).abs > 1e-4 || (s_ab - s_bc).abs > 1e-4

            valid << { a => p_a, b => p_b, c => p_c, t => p_t }
          end

        end
      end
    end

    final = Set.new
    valid.uniq.each do |grid|
      gx_b, gy_b = grid[b][0] - grid[a][0], grid[b][1] - grid[a][1]
      gx_c, gy_c = grid[c][0] - grid[a][0], grid[c][1] - grid[a][1]
      gx_t, gy_t = grid[t][0] - grid[a][0], grid[t][1] - grid[a][1]

      ex_b, ey_b = prereq[b][0] - prereq[a][0], prereq[b][1] - prereq[a][1]
      ex_c, ey_c = prereq[c][0] - prereq[a][0], prereq[c][1] - prereq[a][1]

      det = (gx_b * gy_c - gx_c * gy_b).to_f
      raise 'collinear grid points (det == 0)' if det.zero?

      # solve G * [u, v]^T = [gx_t, gy_t]^T
      u = (gx_t * gy_c - gx_c * gy_t) / det
      v = (gx_b * gy_t - gx_t * gy_b) / det

      # apply weights (u, v) to euclidean basis vectors
      x_t = prereq[a][0] + u * ex_b + v * ex_c
      y_t = prereq[a][1] + u * ey_b + v * ey_c

      final << [x_t.to_i, y_t.to_i]
    end

    final
  end

  def mdist(i1, j1, i2, j2)
    (i1 - i2).abs + (j1 - j2).abs
  end

  def edist(x1, y1, x2, y2)
    Math.hypot(x1 - x2, y1 - y2)
  end

  def paths(connections, start, finish)
    queue = [start]
    visited = Set.new
    score = {start => 0}
    come_from = {}
    while !queue.empty?
      n = queue.shift
      next if visited.include?(n)
      visited << n

      next if finish == n
      next unless connections[n]

      connections[n].each do |n1|
        s = score[n] + 1
        if !score.key?(n1) || score[n1] > s
          queue << n1
          come_from[n1] = n
          score[n1] = s
        end
      end
    end

    path = []
    curr = finish
    while curr
      path << curr
      curr = come_from[curr]
    end

    [score[finish], path.reverse]
  end
end
