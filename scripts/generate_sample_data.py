"""Generate small synthetic sales analytics CSV files using Python standard library only."""

import csv
from pathlib import Path


OUTPUT_DIR = Path(__file__).resolve().parents[1] / "data" / "sample"


def write_csv(file_name, rows):
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    with (OUTPUT_DIR / file_name).open("w", newline="", encoding="utf-8") as csv_file:
        writer = csv.DictWriter(csv_file, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)


def main():
    customers = [
        {"customer_id": "C001", "customer_name": "Aarav Reddy", "customer_segment": "Retail"},
        {"customer_id": "C002", "customer_name": "Diya Sharma", "customer_segment": "Corporate"},
        {"customer_id": "C003", "customer_name": "Vihaan Patel", "customer_segment": "Small Business"},
        {"customer_id": "C004", "customer_name": "Meera Iyer", "customer_segment": "Retail"},
        {"customer_id": "C005", "customer_name": "Sara Ali", "customer_segment": "Corporate"},
        {"customer_id": "C006", "customer_name": "Kabir Khan", "customer_segment": "Retail"},
    ]
    products = [
        {"product_id": "P001", "product_name": "Wireless Mouse", "category": "Accessories"},
        {"product_id": "P002", "product_name": "USB Keyboard", "category": "Accessories"},
        {"product_id": "P003", "product_name": "Laptop Stand", "category": "Office"},
        {"product_id": "P004", "product_name": "Bluetooth Speaker", "category": "Audio"},
        {"product_id": "P005", "product_name": "HD Webcam", "category": "Office"},
    ]
    regions = [
        {"region_id": "R001", "region_name": "South", "country": "India"},
        {"region_id": "R002", "region_name": "West", "country": "India"},
        {"region_id": "R003", "region_name": "North", "country": "India"},
        {"region_id": "R004", "region_name": "East", "country": "India"},
    ]
    sales = []
    for index in range(1, 21):
        product = products[(index - 1) % len(products)]
        quantity = (index % 4) + 1
        unit_price = 699 + (int(product["product_id"][1:]) * 250)
        sales.append(
            {
                "transaction_id": f"T{index:04d}",
                "transaction_date": f"2025-05-{((index - 1) % 20) + 1:02d}",
                "customer_id": f"C{((index - 1) % len(customers)) + 1:03d}",
                "product_id": product["product_id"],
                "region_id": f"R{((index - 1) % len(regions)) + 1:03d}",
                "quantity": str(quantity),
                "unit_price": f"{unit_price:.2f}",
                "discount_amount": f"{(index % 3) * 25:.2f}",
            }
        )

    write_csv("sales_transactions.csv", sales)
    write_csv("customers.csv", customers)
    write_csv("products.csv", products)
    write_csv("regions.csv", regions)
    print(f"Generated sales analytics sample data in {OUTPUT_DIR}")


if __name__ == "__main__":
    main()
