class Node:
    def __init__(self,data):
        self.data=data
        self.left = None
        self.right=None

def insert(root,data):
    if root is None:
        return Node(data)
    elif data < root.data :
        root.left = insert(root.left,data)
    elif data> root.data:
        root.right = insert(root.right,data)
    return root

def inorder(root):
    if root is None:
        return

    inorder(root.left)
    print(root.data)
    inorder(root.right)

def preorder(root):
    if root is None:
        return

    print(root.data)
    preorder(root.left)
    preorder(root.right)

def postorder(root):
    if root is None:
        return

    postorder(root.left)
    postorder(root.right)
    print(root.data)

def search(root,target):
    if root is None:
        return

    if root.data == target:
        return True
    if target<root.data:
        return search(root.left,target)
    else:
        return search(root.right,target)


scores = [10,20,30,40,50]
root = None
for score in scores:
    root =insert(root,score)

print("---inorder---")
print(inorder(root),end="\n")

print("---preorder---")
print(preorder(root),end="\n")

print("---postorder---")
print(postorder(root),end="\n")

target =30
if search(root,target):
    print(target," found !")
else:
    print("Not found !")

