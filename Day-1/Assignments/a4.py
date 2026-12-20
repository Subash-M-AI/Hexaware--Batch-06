#largest and smallest number in a list
nums = [3, 5, 1, 8, 2]
largest = nums[0]
smallest = nums[0]
for num in nums:
    if num > largest:
        largest = num
    if smallest > num:
        smallest = num
print(largest,smallest)