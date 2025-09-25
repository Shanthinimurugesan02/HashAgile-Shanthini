import re

def get_valid_integer(prompt, min_val=None, max_val=None):
    """Prompts the user for an integer and validates it against optional min/max values."""
    while True:
        try:
            user_input = int(input(prompt))
            if min_val is not None and user_input < min_val:
                print(f"Error: Input must be at least {min_val}.")
            elif max_val is not None and user_input > max_val:
                print(f"Error: Input must be at most {max_val}.")
            else:
                return user_input
        except ValueError:
            print("Error: Invalid input. Please enter a valid integer.")

def get_non_empty_string(prompt):
    """Prompts the user for a non-empty string."""
    while True:
        user_input = input(prompt).strip()
        if user_input:
            return user_input
        else:
            print("Error: Input cannot be empty.")
