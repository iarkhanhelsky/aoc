class Solution
  def run(lines)
    cues = {}
    lines.each { |l| parse(l, cues) }

    yield evalp('SHOVEL', cues).join(',')
  end

  def parse(line, cues)
    # A is at 10606,13707
    # B is +17,-161 from A
    # C is -91,+60 from D
    # E is at 10379,13888
    # G is +0,-0 from H
    # SHOVEL is between F and C
    # F is at 9960,13817
    # D is between E and B
    case
    when line.include?('is at')
      v, x, y = line.match(/^(.+?) is at (\d+),(\d+)$/) { |m| [m[1], m[2], m[3]] }
      cues[v] = -> { [x.to_i, y.to_i] }
    when line.include?('is between')
      v, p1, p2 = line.match(/^(.+?) is between (.+?) and (.*)/) { |m| [m[1], m[2], m[3]] }
      cues[v] = -> { between(evalp(p1, cues), evalp(p2, cues)) }
    when line.include?('from')
      v, dx, dy, f = line.match(/^(.+?) is ([+-]\d+),([+-]\d+) from (.+)/) { |m| [m[1], m[2], m[3], m[4]] }
      cues[v] = lambda do
        x, y = *evalp(f, cues)
        [x + dx.to_i, y + dy.to_i]
      end
    else
      raise "unknown: #{line}"
    end
  end

  def between(p1, p2)
    x1, y1 = *p1
    x2, y2 = *p2

    [x1 + (x2 - x1) / 2, y1 + (y2 - y1) / 2]
  end

  def evalp(p, cues)
    v = cues[p]
    if v.nil?
      raise "missing: #{p}"
    end
    if !v.is_a?(Array)
      v = v.call
      cues[p] = v
    end

    v
  end
end
