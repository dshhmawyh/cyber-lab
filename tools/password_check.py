password = input("Enter password: ")
has_digit = any(c.isdigit() for c in password)
if len(password) >= 8 and has_digit:
    print("Strong password")
elif len(password) >= 8:
    print("Medium password, add a number")
else:
    print("Weak password")
