class Solution
  def run(lines)
    commands = lines.first
    commands = commands.split(' ').map { |c| parse_cmd(c) }

    yield exhaustive(commands, limit: 3)
    yield exhaustive(commands)
  end

  def exhaustive(commands, limit: 0)
    variants = [0]
    presses = [0]
    visited = Set.new
    until variants.empty?
      v = variants.pop
      p = presses.pop

      next if limit > 0 && p > limit
      next if limit <= 0 && visited.include?(v)

      visited << v
      commands.map { |c| c.call(v) }
              .reject { |v0| v0 == v }
              .each { |v0| variants << v0; presses << (p + 1) }
    end

    visited.sum
  end

  def parse_cmd(s)
    Command.new(s)
  end

  class Command
    def initialize(s)
      @proc = parse_cmd(s)
      @command = s
    end

    def call(v)
      r = @proc.call(v)
      return v if r > 9999

      r
    end

    def inspect
      @command
    end

    private

    def parse_cmd(c)
      c = c[1..-2]
      case
      when c =~ /^\d*$/
        v = c.to_i
        ->(i) { i * 10 + v }
      when c[0] == '*'
        v = c[1..].to_i
        ->(i) { i * v }
      when c[0] == '/'
        v = c[1..].to_i
        ->(i) { i / v }
      when c.include?('->')
        x, y = *c.split('->')
        ->(i) { i.to_s.gsub(x, y).to_i }
      when c == 'oct'
        ->(i) { i.to_s(8).to_i }
      when c == 'bksp'
        ->(i) { i / 10 }
      else
        raise "unknown: #{c}"
      end
    end
  end
end
