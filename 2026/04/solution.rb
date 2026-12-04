class Solution
  def run(lines)
    yield lines.reject(&:empty?).map { |l| cost(l) }.sum
    yield cost(lines.join)
  end

  def cost(barcode)
    barcode = barcode.chars
    n = 1
    while n < barcode.size
      return n if costn(barcode, n)

      n += 1
    end

    return barcode.size
  end

  def costn(barcode, n)
    j = 0
    while j < n
      i = j
      mask = '?'

      while i < barcode.size
        c = barcode[i]
        mask = c if mask == '?'
        return false if c != mask && c != '?'

        i += n
      end

      j += 1
    end

    true
  end
end
