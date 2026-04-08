# Task 1: Minutes to Human Readable Form
def convert_minutes(minutes):
    hrs = minutes // 60
    mins = minutes % 60
    hr_label = "hr" if hrs == 1 else "hrs"
    return f"{hrs} {hr_label} {mins} minutes"

# Task 2: Remove duplicates using a loop
def remove_duplicates(s):
    unique = ""
    for char in s:
        if char not in unique:
            unique += char
    return unique

# Testing the logic 
if __name__ == "__main__":
    print("--- Python Proficiency ---")
    print(f"130 mins: {convert_minutes(130)}") # Expected: 2 hrs 10 minutes [cite: 43]
    print(f"110 mins: {convert_minutes(110)}") # Expected: 1 hr 50 minutes [cite: 44]
    print(f"Unique String (platinumrx): {remove_duplicates('platinumrx')}")
