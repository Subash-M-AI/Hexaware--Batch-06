"""Drill 1: Binary Search
Time: 15 Minutes
Topic: Searching Techniques – Binary Search
Problem Statement
You are given a sorted list of learner IDs:
learner_ids = [101, 105, 109, 112, 115, 120, 125, 130, 135, 140]
Write a Python function to search for learner ID 125 using the Binary Search algorithm.
Requirements
Do not use the in operator or index() method.
Implement Binary Search manually.
Return the index if the learner ID is found.
Return -1 if the learner ID is not found.
Remember that Python list indexing starts from 0.
Test Your Function
print(binary_search(learner_ids, 125))  # Expected: 6
print(binary_search(learner_ids, 115))  # Expected: 4
print(binary_search(learner_ids, 200))  # Expected: -1
Explain
Why must the data be sorted before applying Binary Search?
What happens to the search space in every iteration?
What is the time complexity of Binary Search?
What is the space complexity of your implementation?
Expected complexity:
Time: O(log n)
Auxiliary space: O(1) for an iterative implementation."""

def binary_search(arr,target):
    low = 0
    high = len(arr) -1
    while(low<=high):
        mid =(low+high)//2
        if arr[mid]<target:
            low = mid+1
        elif arr[mid]>target:
            high = mid-1
        else:
            return mid
    return -1

learner_ids =[101, 105, 109, 112, 115, 120, 125, 130, 135, 140]
print(binary_search(learner_ids, 125))
print(binary_search(learner_ids, 115))
print(binary_search(learner_ids, 200))


