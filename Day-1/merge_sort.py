def merge_sort(arr):
    n = len(arr)
    if n<=1:
        return arr
    mid = n//2

    left = arr[:mid]
    right = arr[mid:]

    left = merge_sort(left)
    right = merge_sort(right)
    return merge(left,right)

def merge(left,right):
    result =[]
    i=0
    j=0
    while i<len(left) and j<len(right):
        if left[i] < right[j]:
            result.append(left[i])
            i+=1
        else:
            result.append(right[j])
            j+=1
    result.extend(left[i:])
    result.extend(right[j:])
    return result

numbers=[38,27,43,3,9,82,10]
print("Sorted array is :",merge_sort(numbers))