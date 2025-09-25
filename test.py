import re

def get_valid_integer(prompt, min_val=None, max_val=None):
    """Prompts the user for an integer and validates it against optional min/max values."""
    while True
if __name__ == "__main__":
    # Validate an integer within a range
    age = get_valid_integer("Enter your age (between 0 and 120): ", min_val=0, max_val=120)
    print(f"Your age is: {age}")

    # Validate a non-empty string
    name = get_non_empty_string("Enter your name: ")
    print(f"Your name is: {name}")

    # Validate an email address
    while True:
        email_input = input("Enter your email address: ")
        if validate_email(email_input):
            print(f"Your email is: {email_input}")
            break
