from collections import deque

def bfs(graph,start):
    visited = {start}
    queue =deque([start])
    while queue:
        node = queue.popleft()
        print(node)

        for neighbour in graph.get(node,[]):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)

graph ={
    "A":["B","C"],
    "B":["D","E"],
    "C":["F","G"],
    "D":[],
    "E":[],
    "F":[],
    "G":[]
}

print(bfs(graph,"A"))

