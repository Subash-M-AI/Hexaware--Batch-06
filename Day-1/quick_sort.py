def quick_sort(arr):
    if len(arr)<=1:
        return arr
    p =arr[-1]

    left =[x for x in arr[:-1] if x<=p]
    right = [x for x in arr[:-1] if x>=p]

    return quick_sort(left) +[p] + quick_sort(right)

print("Quick sorted array is :",quick_sort([38,27,43,3,9,82,10]))