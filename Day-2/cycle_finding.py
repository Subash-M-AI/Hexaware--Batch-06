from collections import deque
graph = {
    "Python Basics": ["Advanced Python", "SQL Basics"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": ["AI Project"],
    "Data Analytics": ["AI Project"],
    "AI Project": []
}


def dfs(graph, node, visited=None):

    if visited is None:
        visited = set()

    if node in visited:
        return

    visited.add(node)

    print(node)

    for neighbor in graph.get(node, []):
        dfs(graph, neighbor, visited)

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

def has_cycle(graph):

    visited = set()
    recursion_stack = set()

    def detect(node):

        visited.add(node)
        recursion_stack.add(node)

        for neighbour in graph.get(node, []):

            if neighbour not in visited:

                if detect(neighbour):
                    return True

            elif neighbour in recursion_stack:

                return True

        recursion_stack.remove(node)

        return False

    for node in graph:

        if node not in visited:

            if detect(node):
                return True

    return False
dfs(graph, "Python Basics")

if has_cycle:
    print("Cycle detected !")
else:
    print("There is no cycle !")