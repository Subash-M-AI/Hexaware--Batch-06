
graph = {
    "Python Basics": ["Advance Python"],
    "Advance Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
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


dfs(graph, "Python Basics")

"""graph = {
    "A": ["B", "C"],
    "B": ["D", "E"],
    "C": ["F", "G"],
    "D": [],
    "E": [],
    "F": [],
    "G": []
}

def dfs(graph, node, visited):

    if node not in visited:

        print(node, end=" ")

        visited.add(node)

        for neighbour in graph[node]:

            dfs(graph, neighbour, visited)


visited = set()

dfs(graph, "A", visited)"""
