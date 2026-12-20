# Greedy
coins =[10,5,1]
amount =19
for coin in coins:
    count = amount//coin
    amount = amount % coin
    print(f"{coin} : {count}")