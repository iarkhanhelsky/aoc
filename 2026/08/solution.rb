class Solution
  def run(lines)
    params = lines.map { |l| l.split(': ') }.inject({}) { |a, e| a.update(e.first => e.last) }

    seed = params['Seed']
    start = params['Password start'].to_i
    len = params['Password length'].to_i
    offset = 100000000000000

    yield generate(seed, start, len)
    yield generate(seed, start + offset, len)
  end

  def generate(seed, start, len)
    pass = ''
    (start...start + len).map do |pos|
      while pos > seed.size
        it = pos - seed.size
        # max_n = ((-1 + (1 + 8 * (start + len - seed.size))**0.5) / 2).ceil
        max_n = ((-1 + (1 + 8 * it)**0.5) / 2).ceil
        i = it - max_n * (max_n - 1) / 2
        pos = max_n + max_n - i
      end

      pass += seed[pos - 1]
    end

    pass
  end
end
