> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Domains & DNS

[![CI](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Đăng ký, gia hạn, chuyển tên miền, quản lý nameserver, liên hệ và vùng DNS qua User API.

Bộ SDK chính thức cho **HiTechCloud Domains & DNS** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 69 endpoint trong 6 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/ten-mien](https://hitechcloud.vn/ten-mien) |
| Package Laravel | [hitechcloudvn/hitechcloud-domain-laravel](https://github.com/hitechcloudvn/hitechcloud-domain-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Khoá API (hbuat_... personal access token or JWT) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-domain-sdk/releases/download/v0.3.0/hitechcloud-domain-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-domain @ git+https://github.com/hitechcloudvn/hitechcloud-domain-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-domain-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/domain-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/domain-sdk)) |
| Java 17+ | tải `hitechcloud-domain-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-domain:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Domain.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.Domain` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-domain", git: "https://github.com/hitechcloudvn/hitechcloud-domain-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-domain` ([crates.io](https://crates.io/crates/hitechcloud-domain)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-domain-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-domain-sdk.git", from: "0.3.0")`, product `HiTechCloudDomain` |
| Dart 3.3+ / Flutter | `hitechcloud_domain: {git: {url: https://github.com/hitechcloudvn/hitechcloud-domain-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_domain` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `domains` | [Đăng ký tên miền](https://hitechcloud.vn/ten-mien) | `ten-mien` |
| `dns-zone` | [DNS Zone](https://hitechcloud.vn/ten-mien) | `dns-zone` |

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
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
| `domains` | PUT | `/domain/{id}/autorenew` | Enable/disable domain autorenew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | POST | `/domain/lookup` | Domain availability |
| `domains` | GET | `/domain/order` | Available TLDs |
| `domains` | POST | `/domain/order` | Order new domain **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | GET | `/domain/order/{id}/form` | Additinal data for TLD |
| `domains` | POST | `/domain/{id}/renew` | Renew domain **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | GET | `/domain/{id}/dnssec/fetch` | Fetch DNSSEC key from nameservers |
| `domains` | GET | `/whoislookup/{domain}` | Perform WHOIS Lookup |
| `domains` | GET | `/domain/{id}/documents` | Get Documents |
| `dnsManage` | POST | `/domain/{id}/reg` | Register domain nameservers |
| `dnsManage` | GET | `/domain/{id}/dns` | DNS RecordsDNS Records |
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
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `dns` | GET | `/dns` | List DNS |
| `dns` | POST | `/service/{service_id}/dns` | Add DNS Zone |
| `dns` | GET | `/service/{service_id}/dns` | List DNS for service |
| `dns` | GET | `/service/{service_id}/dns/{zone_id}` | Get DNS details |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}` | Remove DNS zone **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `dns` | POST | `/service/{service_id}/dns/{zone_id}/records` | Add DNS Record |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Edit DNS Record |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Remove DNS Record **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/comment` | Set DNS zone comment |
| `clouDns` | GET | `/service/{id}/cloudns/zones` | List DNS Zones |
| `clouDns` | GET | `/service/{id}/cloudns/zone/{domain}/records` | List Zone Records |
| `clouDns` | POST | `/service/{id}/cloudns/zone/{domain}/record` | Add DNS Record |
| `clouDns` | PUT | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Edit DNS Record |
| `clouDns` | DELETE | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Delete DNS Record **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `willExpired` | GET | `/willexpired` | List Expiring |
| `willExpired` | GET | `/willexpired/summary` | Expiring Summary |
| `willExpired` | GET | `/willexpired/config` | Module Config |
| `willExpired` | GET | `/willexpired/invoices` | Open Renewal Invoices |
| `willExpired` | GET | `/willexpired/requests` | Renewal Request Log |
| `willExpired` | GET | `/willexpired/export` | Export All |
| `willExpired` | GET | `/willexpired/{type}/{id}` | Item Detail |
| `willExpired` | POST | `/willexpired/{type}/{id}/renew` | Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `willExpired` | GET | `/willexpired/{type}/{id}/autorenew` | Get AutoRenew |
| `willExpired` | PUT | `/willexpired/{type}/{id}/autorenew` | Set AutoRenew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
