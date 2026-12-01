class Solution
  def run(lines)
    lines.map(&:to_i)
         .tally
         .sort_by { |_k, v| -v }
         .map(&:first)
         .then { |freqs| [..2, -3..].each { |range| yield freqs[range].inject(&:*) } }
  end
end
