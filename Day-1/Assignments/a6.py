#fibonnaci # dynamic
def fibonacci(n):

    dp = [0] * n

    if n >= 2:
        dp[1] = 1

    for i in range(2, n):
        dp[i] = dp[i-1] + dp[i-2]

    return dp


n = int(input("Enter number of terms: "))
result = fibonacci(n)
print("Fibonacci Series:")
for num in result:
    print(num, end=" ")
