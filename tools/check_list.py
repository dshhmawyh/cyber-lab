passwords = ["123", "password", "Abcdefg1"]
for p in passwords:
    if len(p) >= 8:
        print(p, "-> OK length")
    else:
        print(p, "-> Too short")
