class hashtable:
    def __init__(self,size):
        self.size= size
        self.table = [[] for i in range(size)]

    def hash_function(self,key):
        return key%self.size

    def insert(self, key, value):
        index = self.hash_function(key)

        for i, (k, v) in enumerate(self.table[index]):
            if k == key:
                self.table[index][i] = (key, value)
                return

        self.table[index].append((key, value))

    def search(self, key):
        index = self.hash_function(key)

        for k, v in self.table[index]:
            if k == key:
                return v

        return "Not Found"
    def display(self):
        for i in range(self.size):
            print(i, ":", self.table[i])

ht = hashtable(10)

# Inserting Records
ht.insert(101, "Amit")
ht.insert(102, "Neha")
ht.insert(103, "Raj")
ht.insert(104, "Priya")

print("Search:", ht.search(103))


ht.insert(103, "Rahul")
print("Updated:", ht.search(103))

ht.display()

