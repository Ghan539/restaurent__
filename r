print("--- WELCOME TO TAJJ DINER HOUSE ---\n")

MENU = [
    ("Mineral Water", 50),
    ("Cheese Pasta", 350),
    ("Spicy Burger", 200),
    ("Lava Cake", 250),
    ("Garlic Bread", 150)
]

HIDDEN = {"Sitting": 50, "Ambiance": 30, "Service": 0.10}

cart = []
unique = set()

while True:
    for i, (name, price) in enumerate(MENU, 1):
        print(f"{i}. {name} - Rs.{price}")
    print("6. Generate Bill\n")

    try:
        c = int(input("Choose item: "))
    except:
        print("Enter a valid number!\n")
        continue

    if c == 6:
        break
    if 1 <= c <= 5:
        item = MENU[c-1]
        cart.append(item)
        unique.add(item[0])
        print(f"Added {item[0]}\n")
    else:
        print("Invalid choice!\n")

# BILL
print("\n==== FINAL BILL ====")

if not cart:
    print("No items ordered. Total = Rs.0")
else:
    food_total = sum(price for _, price in cart)
    print("Ordered Items:")
    for n, p in cart:
        print(f"- {n}: Rs.{p}")

    extras = HIDDEN["Sitting"] + HIDDEN["Ambiance"]

    if len(unique) > 2:
        extras += 100
        print("+ Table Space Fee: Rs.100")

    service = food_total * HIDDEN["Service"]
    extras += service

    print(f"+ Sitting Fee: Rs.{HIDDEN['Sitting']}")
    print(f"+ Ambiance Tax: Rs.{HIDDEN['Ambiance']}")
    print(f"+ Service Charge (10%): Rs.{service:.2f}")

    subtotal = food_total + extras
    gst = subtotal * 0.18
    total = subtotal + gst

    print("----------------------")
    print(f"Subtotal: Rs.{subtotal:.2f}")
    print(f"GST (18%): Rs.{gst:.2f}")
    print(f"TOTAL: Rs.{total:.2f}")
    print("======================")

print("Thank you! Come again!")
