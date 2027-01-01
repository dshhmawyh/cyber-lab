password = input("Enter password: ")
has_digit = any(c.isdigit() for c in password)
has_upper = any(c.isupper() for c in password)
if len(password) >= 8 and has_digit and has_upper:
    print("Strong password")
elif len(password) >= 8:
    print("Medium password, add a number and a capital letter")
else:
    print("Weak password")
