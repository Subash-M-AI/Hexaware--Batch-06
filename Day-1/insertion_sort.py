def insertion_sort(arr):
    n = len(arr)
    for i in range(n):
        key = arr[i]
        j = i-1
        while j>=0 and arr[j]> key:
            arr[j+1] = arr[j]
            j = j-1
        arr[j+1]= key
    return arr

numbers = [50,28,30,18,30,17]
print("Sorted array is :",insertion_sort(numbers))