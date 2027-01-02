with open("data/common.txt") as f:
    COMMON = [line.strip() for line in f]

def check(p):
    if p.lower() in COMMON:
        return "Weak"
    score = 0
    if len(p) >= 8:
        score = score + 1
    if any(c.isdigit() for c in p):
        score = score + 1
    if any(c.isupper() for c in p):
        score = score + 1
    if score == 3:
        return "Strong"
    elif score == 2:
        return "Medium"
    else:
        return "Weak"

result = ""
while result != "Strong":
    password = input("Enter password: ")
    result = check(password)
    print(result)
print("Accepted")
