def selection_sort(arr):
    n = len(arr)
    for i in range(n):
        min = i
        for j in range(i+1,n):
            if arr[j]<arr[min]:
                min =j
        temp =arr[i]
        arr[i]= arr[min]
        arr[min] =temp
    return arr

numbers = [10,30,27,49,40,15]
result = selection_sort(numbers)
print("Sorted array is:",result)
