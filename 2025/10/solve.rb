require "./aoc"
require "z3"

def find_combination(indicator, buttons)
  state = Array.new(indicator.length, 0)
  n = 1

  while true do
    n.times do
      buttons.repeated_combination(n).each do |button|
        button.each do |b|
          b.each { |x| state[x.to_i] = (state[x.to_i] + 1) % 2}
        end

        return n if state == indicator
        state = Array.new(indicator.length, 0)
      end
    end
    n += 1
  end
end

def find_min_joltage_presses(targets, buttons)
  solver = Z3::Optimize.new

  # Create variables for number of presses for each button
  presses = buttons.map.with_index { |_, i| Z3.Int("x#{i}") }

  # Each press count must be non-negative
  presses.each { |p| solver.assert(p >= 0) }

  # For each counter, the sum of presses affecting it must equal target
  targets.each_with_index do |target, counter_idx|
    affecting_presses = buttons.each_with_index
      .select { |btn, _| btn.include?(counter_idx) }
      .map { |_, i| presses[i] }

    if affecting_presses.empty?
      return Float::INFINITY if target != 0
    else
      solver.assert(affecting_presses.reduce(:+) == target)
    end
  end

  # Minimize total presses
  solver.minimize(presses.reduce(:+))

  if solver.satisfiable?
    model = solver.model
    presses.map { |p| model[p].to_i }.sum
  else
    Float::INFINITY
  end
end

AdventOfCode.timed_run do
  part1 = 0
  part2 = 0

  AdventOfCode.read_input(:lines).each do |line|
    # Parse joltage requirements (in curly braces)
    joltage_match = line.match(/\{([^}]+)\}/)
    targets = joltage_match[1].split(",").map(&:to_i)

    # Parse buttons (between ] and {)
    buttons_part = line[line.index("]")+1...line.index("{")]
    buttons = buttons_part.scan(/\(([^)]+)\)/).map { |m| m[0].split(",").map(&:to_i) }

    # Part 1 - original parsing for indicator lights
    line_p1 = line.slice(..line.index("{")-1).split("]")
    indicator = line_p1.first.sub("[", "").gsub("#", "1").gsub(".", "0").chars.map(&:to_i)
    buttons_p1 = line_p1.last.gsub("(", "").gsub(")", "").split(" ").map { |x| x.gsub(",", "").chars }
    part1 += find_combination(indicator, buttons_p1)

    # Part 2 - joltage configuration
    part2 += find_min_joltage_presses(targets, buttons)
  end

  puts part1
  puts part2
end
