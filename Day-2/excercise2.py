def average_all(scores, key):

    window_sum = 0
    avg = []

    # Calculate first window
    for i in range(key):
        window_sum += scores[i]

    avg_sum = window_sum / key
    avg.append(avg_sum)

    # Slide the window
    for i in range(key, len(scores)):

        window_sum = window_sum + scores[i] - scores[i-key]

        avg_sum = window_sum / key
        avg.append(avg_sum)

    return avg


scores = [70, 80, 90, 60, 85, 95]

print("Averages:", average_all(scores, 3))