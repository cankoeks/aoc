
# test_input = open("test.txt", "r").read().strip().split("\n")
# input = open("input.txt", "r").read().strip().split("\n")
# nums = {}

# for line in input:
#   if line not in nums:
#     nums[line] = 1
#   else:
#     nums[line] += 1

# print(nums) 

# x = sorted(nums.items(), key=lambda x: x[1], reverse=False)
# print(x) 

# p1 = int(x[0][0]) * int(x[1][0]) * int(x[2][0])
# print(p1)

FILE_NAME = "input.txt"
nums = {}

input = open(FILE_NAME, "r").read().strip().split("\n")

for line in input:
  nums[line] = nums.get(line, 0) + 1

sorted_nums = sorted(nums.items(), key=lambda x: x[1], reverse=True)[:3]
p1 = int(sorted_nums[0][0]) * int(sorted_nums[1][0]) * int(sorted_nums[2][0])
print(p1)


import numpy as np

p1 = np.prod([int(x[0]) for x in sorted_nums])
print(p1)