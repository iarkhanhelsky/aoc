class Solution
  def run(lines)
    freqs = lines.map(&:to_i)
                  .inject({}) { |a, e| a.update(e => (a[e] || 0) + 1) }
                  .sort_by { |_k, v| -v }
                  .map { |k, _v| k }

    yield freqs[0..2].inject(&:*)
    yield freqs[-3..].inject(&:*)
  end
end
