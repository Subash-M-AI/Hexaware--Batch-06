def heap_sort(arr,n,i):
    largest =i
    left = i*2+1
    right = i*2+2

    if left<n and arr[left]>arr[largest]:
        largest =left
    if right<n and arr[right]>arr[largest]:
        largest =right

    if largest !=i:
        arr[i],arr[largest]= arr[largest],arr[i]
        heap_sort(arr,n,largest)

def sorty(arr):
    n = len(arr)

    for i in range(n//2-1,-1,-1):
        heap_sort(arr,n,i)
    for i in range(n-1,0,-1):
        arr[i],arr[0]=arr[0],arr[i]
        heap_sort(arr,i,0)
    return arr

numbers =[38,27,43,3,9,82,10]
print("Sorted heap array is :",sorty(numbers))