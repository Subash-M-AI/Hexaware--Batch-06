"""class Node:
    def __init__(self,data):
        self.data=data
        self.next = None

Node1 = Node(10)
Node2 =Node(20)
Node3 = Node(30)

Node1.next =Node2
Node2.next = Node3
temp = Node1

while temp is not None:
    print(temp.data,end ="->")
    temp = temp.next"""

class Node:
    def __init__(self,data):
        self.data=data
        self.next = None
