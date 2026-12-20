import time
learner_dict = {i:f"learner -{i}" for i in range(10000)}
start = time.perf_counter()
learner_dict.get(9999)
end= time.perf_counter()

print("Look_up time :",end-start)

learner ={
    101: "subash",
    102: "raja",
    103: "satha",
    104:"subash"
}

def update_learner(learner,id,name):
    if id in learner:
        learner[id]= name
        return "Update Successfully"
    else:
        return "learner not found !"

def search_id(learner,id):
    if id in learner:
        return learner[id]
    return "learner not found"

def find_duplicates(learner_ids):

    seen = set()
    duplicate = set()

    for i in learner_ids:

        if i in seen:
            duplicate.add(i)
        else:
            seen.add(i)

    return duplicate


learner_ids = [101, 102, 103, 101, 104, 102]



print(search_id(learner,103))
print(update_learner(learner,102,"rajagopal"))
print(find_duplicates(learner_ids))