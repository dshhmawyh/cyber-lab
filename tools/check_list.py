def check(p):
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

passwords = ["123", "password", "Abcdefg1"]
for p in passwords:
    print(p, "->", check(p))
