"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_domain import ApiError, Domain


def main() -> None:
    client = Domain()
    try:
        print(client.domains.domain2())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
