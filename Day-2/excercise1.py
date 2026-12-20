#maximum sum
"""attendance = [20, 18, 22, 19, 21, 25, 23]
Find the maximum attendance total over any three consecutive days.
"""
def max_sum(attendance,key):
    sum =0
    window_sum=0
    for i in range(key):
        window_sum += attendance[i]

    sum = window_sum
    for i in range(key,len(attendance)):
        window_sum = window_sum + attendance[i] - attendance[i-key]

        if sum<window_sum:
            sum = window_sum
    return sum

attendance = [20, 18, 22, 19, 21, 25, 23]
print("Max sum of attendance :",max_sum(attendance,3))
