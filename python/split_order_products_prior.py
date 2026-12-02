import csv
from pathlib import Path

base_folder = Path(__file__).resolve().parent
input_file = base_folder / "order_products__prior.csv"
output_folder = base_folder / "instacart_split"

output_folder.mkdir(exist_ok=True)

rows_per_file = 3_000_000

total_rows = 0
part_number = 0

with input_file.open("r", newline="", encoding="utf-8") as source:
    reader = csv.reader(source)
    header = next(reader)

    output_file = None

    try:
        for row in reader:
            if total_rows % rows_per_file == 0:
                if output_file:
                    output_file.close()

                part_number += 1

                file_path = output_folder / f"prior_part_{part_number:02d}.csv"

                output_file = file_path.open(
                    "w", newline="", encoding="utf-8"
                )

                writer = csv.writer(output_file)
                writer.writerow(header)

            writer.writerow(row)
            total_rows += 1

    finally:
        if output_file:
            output_file.close()

print(f"Total rows processed: {total_rows:,}")
print(f"Total files created: {part_number}")
print("Prior dataset splitting completed!")
