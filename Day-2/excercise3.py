def longest_streak(attendance):
    count = 0
    max_count = 0
    for i in range(len(attendance)):

        if attendance[i] == 1:
            count += 1

        else:
            count = 0
        if count > max_count:
            max_count = count
    return max_count
attendance = [1, 1, 0, 1, 1, 1, 0, 1]

print("Longest attendance streak:", longest_streak(attendance))