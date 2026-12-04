class Solution
  def run(lines)
    yield lines.reject(&:empty?).map { |l| cost(l) }.sum
  end

  def cost(barcode)
    chars = barcode.chars
    palette = chars.reject { |c| c == '?' }.uniq.freeze
    return 1 if chars.uniq == ['?']

    candidates = pick_next(chars, 0, palette).dup
    # all = []
    until candidates.empty?
      candidates.sort_by!(&:size)
      n = candidates.shift


      next if n.size >= barcode.size
      return n.size if check(barcode, n)

      t = pick_next(barcode, n.size, palette).map { |e| n + e }
      candidates += t
    end

    # all.sort_by!(&:size).first.size\
    barcode.size
  end

  def pick_next(chars, offset, palette)
    return palette if chars[offset] == '?'

    [chars[offset]]
  end

  def check(barcode, pattern)
    # barcode ?vb??
    # pattern bv
    i = 0
    j = 0

    while i < barcode.size
      return false if barcode[i] != '?' && barcode[i] != pattern[j]

      i += 1
      j = (j + 1) % pattern.size
    end

    true
  end
end
