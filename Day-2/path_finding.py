
from collections import deque

def find_path(graph, start, target):

    queue = deque([(start, [start])])
    visited = {start}
    while queue:
        node, path = queue.popleft()
        if node == target:
            return path
        for neighbour in graph.get(node, []):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))
    return None


"""graph = {
    "Python Basics": ["Advance Python"],
    "Advance Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}"""
graph ={
    "A":["B","C"],
    "B":["D","E"],
    "C":["F","G"],
    "D":[],
    "E":[],
    "F":[],
    "G":[]
}

print(find_path(graph, "A", "F"))
