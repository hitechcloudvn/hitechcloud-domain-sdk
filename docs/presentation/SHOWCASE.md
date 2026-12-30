<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Domains & DNS SDK"></p>

# HiTechCloud Domains & DNS SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Register, renew and point domains, and edit DNS zones, through the HiTechCloud User API.

Download: [PowerPoint](hitechcloud-domain-sdk-en.pptx) · [PDF](hitechcloud-domain-sdk-en.pdf)

## Fewer forgotten renewals

| Before | With this project |
| --- | --- |
| Someone checks expiry dates in a calendar | The expiring group lists what is due and opens renewal invoices |
| Changing nameservers on thirty names takes an afternoon | A short script updates each name and reports errors |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## From search to DNS records

<img src="images/features-en.png" alt="Availability and TLDs; Order and renew; Name settings; Zones and DNSSEC; Server and mobile languages; OTE sandbox">

## Registering a name from code

<img src="images/flow-en.png" alt="Check the name → Try it on OTE → Order → Point it">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 69 endpoints |
| Endpoint groups: 6 | services, domains, dnsManage, dns, clouDns, willExpired |
| hitechcloud-domain-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/domain-sdk
cargo add hitechcloud-domain

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-domain-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Know this first

- **Orders cost money.** Registration and renewal create real invoices outside the OTE sandbox
- **Not the reseller API.** Resellers with an API contract should use the HiTechCloud Registrar SDK instead
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-domain-sdk-en.pdf)
