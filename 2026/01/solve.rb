p File.read("test.txt").strip().split("\n").each_with_object({}) { |line, nums| nums[line] = nums.fetch(line, 0) + 1 }.sort_by { |_, count| -count }.map { |num, _| num.to_i }.take(3).reduce(:*)
p File.read("test.txt").strip().split("\n").tally.sort_by { |_, count| -count }.map { |num, _| num.to_i }.take(3).reduce(:*)
p File.read("test.txt").split.tally.sort_by { |_, count| -count }.map { |num, _| num.to_i }.take(3).reduce(:*)
p eval File.read("test.txt").split.tally.max_by(3){_2}.map{it[0]}*?*
p eval `cat test.txt`.split.tally.max_by(3){_2}.map{it[0]}*?*