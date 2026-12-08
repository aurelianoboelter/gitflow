from pathlib import Path
import datetime

VERSION = (Path(__file__).parent.parent / "VERSION").read_text().strip()


def main():
    print(f"App v{VERSION}")


if __name__ == "__main__":
    main()
