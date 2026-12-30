<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Domains & DNS SDK: Register, renew and point domains, and edit DNS zones, through the HiTechCloud User API"></p>

# HiTechCloud Domains & DNS SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for domains and DNS in the HiTechCloud User API: availability, orders, nameservers, contacts, DNSSEC and zone records. For customers who manage many names, or build a small domain panel. You need a my.hitechcloud.vn account with a personal access token.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-domain-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-domain-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="From search to DNS records: Availability and TLDs; Order and renew; Name settings; Zones and DNSSEC; Server and mobile languages; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Check the name → Try it on OTE → Order → Point it"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/ten-mien](https://hitechcloud.vn/ten-mien) |
| Laravel package | [hitechcloudvn/hitechcloud-domain-laravel](https://github.com/hitechcloudvn/hitechcloud-domain-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-domain-sdk/releases/download/v0.3.0/hitechcloud-domain-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-domain @ git+https://github.com/hitechcloudvn/hitechcloud-domain-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-domain-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/domain-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/domain-sdk)) |
| Java 17+ | download `hitechcloud-domain-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-domain:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Domain.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.Domain` once published) |
| Ruby 3.1+ | `gem "hitechcloud-domain", git: "https://github.com/hitechcloudvn/hitechcloud-domain-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-domain` ([crates.io](https://crates.io/crates/hitechcloud-domain)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-domain-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-domain-sdk.git", from: "0.3.0")`, product `HiTechCloudDomain` |
| Dart 3.3+ / Flutter | `hitechcloud_domain: {git: {url: https://github.com/hitechcloudvn/hitechcloud-domain-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_domain` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Domain } from "hitechcloud-domain";

const client = new Domain({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.domains.domain2();
```

**Python**

```python
from hitechcloud_domain import Domain

client = Domain()  # reads HITECHCLOUD_* from the environment
result = client.domains.domain2()
```

**Go**

```go
client, err := domain.NewClient(domain.Options{}) // reads HITECHCLOUD_*
result, err := client.Domains.Domain2(ctx)
```

**Kotlin**

```kotlin
val client = Domain() // reads HITECHCLOUD_*
val result = client.domains.domain2() // suspend
```

**Swift**

```swift
let client = try Domain() // reads HITECHCLOUD_*
let result = try await client.domains.domain2()
```

**Dart / Flutter**

```dart
final client = Domain(); // reads HITECHCLOUD_*
final result = await client.domains.domain2();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new Domain({ baseUrl: "ote" })` |
| Python | `Domain(base_url="ote")` |
| Go | `domain.NewClient(domain.Options{BaseURL: "ote"})` |
| PHP | `new DomainClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new DomainClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudDomain::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `Domain(ClientOptions(baseUrl = "ote"))` |
| Swift | `Domain(options: ClientOptions(baseURL: "ote"))` |
| Dart | `Domain(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `domains` | [Đăng ký tên miền](https://hitechcloud.vn/ten-mien) | `ten-mien` |
| `dns-zone` | [DNS Zone](https://hitechcloud.vn/ten-mien) | `dns-zone` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `domains` | GET | `/whois/{domain}` | Whois Domain |
| `domains` | GET | `/domain` | List Domains |
| `domains` | GET | `/domain/{id}` | Domain details |
| `domains` | GET | `/domain/name/{name}` | Domain details by name |
| `domains` | GET | `/domain/{id}/ns` | Get domain nameservers |
| `domains` | PUT | `/domain/{id}/ns` | Update domain nameservers |
| `domains` | GET | `/domain/{id}/epp` | Get domain EPP Code |
| `domains` | POST | `/domain/{id}/sync` | Synchronize domain |
| `domains` | GET | `/domain/{id}/reglock` | Get domain lock |
| `domains` | PUT | `/domain/{id}/reglock` | Update domain lock |
| `domains` | PUT | `/domain/{id}/idprotection` | Update domain ID Protection |
| `domains` | GET | `/domain/{id}/contact` | Get domain contact info |
| `domains` | PUT | `/domain/{id}/contact` | Update domain contact info |
| `domains` | GET | `/domain/{id}/emforwarding` | Get email forwarding |
| `domains` | PUT | `/domain/{id}/emforwarding` | Update email forwarding |
| `domains` | PUT | `/domain/{id}/forwarding` | Update domain forwarding |
| `domains` | GET | `/domain/{id}/autorenew` | Get domain autorenew |
| `domains` | PUT | `/domain/{id}/autorenew` | Enable/disable domain autorenew **(real, billable or irreversible)** |
| `domains` | POST | `/domain/lookup` | Domain availability |
| `domains` | GET | `/domain/order` | Available TLDs |
| `domains` | POST | `/domain/order` | Order new domain **(real, billable or irreversible)** |
| `domains` | GET | `/domain/order/{id}/form` | Additional data for a TLD |
| `domains` | POST | `/domain/{id}/renew` | Renew domain **(real, billable or irreversible)** |
| `domains` | GET | `/domain/{id}/dnssec/fetch` | Fetch DNSSEC key from nameservers |
| `domains` | GET | `/whoislookup/{domain}` | Perform WHOIS Lookup |
| `domains` | GET | `/domain/{id}/documents` | Get Documents |
| `dnsManage` | POST | `/domain/{id}/reg` | Register domain nameservers |
| `dnsManage` | GET | `/domain/{id}/dns` | DNS records |
| `dnsManage` | POST | `/domain/{id}/dns` | Create DNS Records |
| `dnsManage` | PUT | `/domain/{id}/dns/{index}` | Update DNS Records |
| `dnsManage` | DELETE | `/domain/{id}/dns/{index}` | Remove DNS Records |
| `dnsManage` | GET | `/domain/{id}/dns/types` | DNS Records Types |
| `dnsManage` | GET | `/domain/{id}/dnssec/flags` | Returns the available flags |
| `dnsManage` | GET | `/domain/{id}/dnssec` | Returns the list of DNSSEC keys |
| `dnsManage` | PUT | `/domain/{id}/dnssec` | Adds the DNSSEC key |
| `dnsManage` | DELETE | `/domain/{id}/dnssec/{key}` | Remove the DNSSEC key |
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `dns` | GET | `/dns` | List DNS |
| `dns` | POST | `/service/{service_id}/dns` | Add DNS Zone |
| `dns` | GET | `/service/{service_id}/dns` | List DNS for service |
| `dns` | GET | `/service/{service_id}/dns/{zone_id}` | Get DNS details |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}` | Remove DNS zone **(real, billable or irreversible)** |
| `dns` | POST | `/service/{service_id}/dns/{zone_id}/records` | Add DNS Record |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Edit DNS Record |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Remove DNS Record **(real, billable or irreversible)** |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/comment` | Set DNS zone comment |
| `clouDns` | GET | `/service/{id}/cloudns/zones` | List DNS Zones |
| `clouDns` | GET | `/service/{id}/cloudns/zone/{domain}/records` | List Zone Records |
| `clouDns` | POST | `/service/{id}/cloudns/zone/{domain}/record` | Add DNS Record |
| `clouDns` | PUT | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Edit DNS Record |
| `clouDns` | DELETE | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Delete DNS Record **(real, billable or irreversible)** |
| `willExpired` | GET | `/willexpired` | List Expiring |
| `willExpired` | GET | `/willexpired/summary` | Expiring Summary |
| `willExpired` | GET | `/willexpired/config` | Module Config |
| `willExpired` | GET | `/willexpired/invoices` | Open Renewal Invoices |
| `willExpired` | GET | `/willexpired/requests` | Renewal Request Log |
| `willExpired` | GET | `/willexpired/export` | Export All |
| `willExpired` | GET | `/willexpired/{type}/{id}` | Item Detail |
| `willExpired` | POST | `/willexpired/{type}/{id}/renew` | Renew **(real, billable or irreversible)** |
| `willExpired` | GET | `/willexpired/{type}/{id}/autorenew` | Get AutoRenew |
| `willExpired` | PUT | `/willexpired/{type}/{id}/autorenew` | Set AutoRenew **(real, billable or irreversible)** |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
