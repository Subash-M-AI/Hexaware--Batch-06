graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print(graph)

print("Python Basic connected course:")
print(graph["Python Basics"])

print("All vertice course name")
for vertice in graph:
    print(vertice)

vertices = list(graph.keys())
matrix =[]
for i in vertices:
    row =[]
    for neighbour in vertices:
        if neighbour in graph[i]:
            row.append(1)
        else:
            row.append(0)
    matrix.append(row)

print(vertices)
for i in range(len(vertices)):
    print( matrix[i])