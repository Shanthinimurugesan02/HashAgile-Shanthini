import random

# Example with a list
my_list = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
sample_size = 3
random_sample = random.sample(my_list, sample_size)
print(f"Random sample from list: {random_sample}")

random_sample_str = random.sample(my_string, sample_size_str)
print(f"Random sample from string: {''.join(random_sample_str)}")

# Example with a tuple
my_tuple = ('apple', 'banana', 'cherry', 'date', 'elderberry')

print(f"Random sample from tuple: {random_sample_tuple}")
