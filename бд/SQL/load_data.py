import csv
import re
from datetime import datetime
from pathlib import Path
import pg8000.dbapi

DB_CONFIG = {
    "host": "localhost",
    "port": 5432,
    "database": "postgres",
    "user": "postgres",
    "password": "ВАШ ПАРОЛЬ",
}

CSV_DIR = Path(".")

LOAD_ORDER = [
    "genre",
    "stage",
    "contractor",
    "sponsor",
    "artist",
    "employee",
    "equipment",
    "shift",
    "artist_genre",
    "employee_shift",
    "performance",
    "sponsorship",
    "contract_version",
    "ticket_category",
    "price_history",
    "ticket",
]

RU_MONTHS = {
    "января": 1,
    "февраля": 2,
    "марта": 3,
    "апреля": 4,
    "мая": 5,
    "июня": 6,
    "июля": 7,
    "августа": 8,
    "сентября": 9,
    "октября": 10,
    "ноября": 11,
    "декабря": 12,
}


def parse_date_or_null(val: str | None):
    if val is None:
        return None
    text = val.strip()
    if not text:
        return None

    for fmt in ("%Y-%m-%d", "%Y-%m-%d %H:%M:%S", "%d.%m.%Y", "%d.%m.%Y %H:%M:%S"):
        try:
            return datetime.strptime(text, fmt)
        except ValueError:
            pass

    match = re.match(
        r"^(\d{1,2})\s+([а-яё]+)\s+(\d{4})(?:\s*г\.)?$",
        text.lower(),
    )
    if match:
        day = int(match.group(1))
        month_name = match.group(2)
        year = int(match.group(3))
        if month_name in RU_MONTHS:
            return datetime(year, RU_MONTHS[month_name], day).date()

    return text


def clean_row(table: str, row: list[str]) -> list:
    cleaned = [cell.strip() if cell.strip() != "" else None for cell in row]
    if table == "contract_version":
        if len(cleaned) > 4 and cleaned[4] is not None:
            cleaned[4] = parse_date_or_null(cleaned[4])
        if len(cleaned) > 5 and cleaned[5] is not None:
            cleaned[5] = parse_date_or_null(cleaned[5])
    return cleaned


def main():
    conn = pg8000.dbapi.connect(**DB_CONFIG)
    cur = None
    try:
        cur = conn.cursor()
        for table in LOAD_ORDER:
            csv_path = CSV_DIR / f"{table}.csv"
            if not csv_path.exists():
                print(f"Пропущен (нет файла): {csv_path}")
                continue

            with open(csv_path, encoding="utf-8-sig", newline="") as f:
                reader = csv.reader(f)
                raw_headers = next(reader, None)
                if not raw_headers:
                    print(f"{table}: нет заголовков, пропущено")
                    continue

                headers = [h.strip().lstrip("\ufeff") for h in raw_headers]
                rows = [
                    clean_row(table, r)
                    for r in reader
                    if any(cell.strip() for cell in r)
                ]

            if not rows:
                print(f"{table}: пусто")
                continue

            placeholders = ", ".join(["%s"] * len(headers))
            col_list = ", ".join(headers)
            sql = (
                f"INSERT INTO music_festival.{table} ({col_list}) "
                f"VALUES ({placeholders})"
            )
            cur.executemany(sql, rows)
            print(f"Загружено в music_festival.{table}: {len(rows)} строк")

        conn.commit()
        print("Готово: все таблицы успешно загружены.")
    except Exception as exc:
        conn.rollback()
        print("Ошибка при загрузке:", exc)
        raise
    finally:
        if cur is not None:
            cur.close()
        conn.close()


if __name__ == "__main__":
    main()
