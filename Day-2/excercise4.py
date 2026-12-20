from collections import deque
courses = {    "Python Basics": ["Advanced Python"],
            "Advanced Python": ["Machine Learning"],
            "SQL": ["Data Analytics"],
            "Machine Learning": []}

def path_finding(courses,start,target):
    visited={start}
    queue =deque([(start,[start])])
    while queue:
        node,path =queue.popleft()
        if node == target:
            return path
        for neighbour in courses.get(node,[]):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour,path+[neighbour]))
    return node

print(path_finding(courses,"Python Basics","Machine Learning"))