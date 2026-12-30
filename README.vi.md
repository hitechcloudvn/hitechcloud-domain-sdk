<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Domains & DNS: Đăng ký, gia hạn, trỏ tên miền và sửa vùng DNS qua User API của HiTechCloud"></p>

# SDK HiTechCloud Domains & DNS

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho tên miền và DNS trong User API của HiTechCloud: kiểm tra, đặt mua, nameserver, liên hệ, DNSSEC và bản ghi. Dành cho khách quản lý nhiều tên miền hoặc tự làm bảng quản lý nhỏ. Bạn cần tài khoản my.hitechcloud.vn và token cá nhân.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-domain-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-domain-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Từ tìm tên đến bản ghi DNS: Kiểm tra tên và TLD; Đặt mua và gia hạn; Thiết lập tên miền; Vùng DNS và DNSSEC; Cho cả máy chủ và di động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Kiểm tra tên → Thử trên OTE → Đặt mua → Trỏ tên miền"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-domain-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/ten-mien](https://hitechcloud.vn/ten-mien) |
| Package Laravel | [hitechcloudvn/hitechcloud-domain-laravel](https://github.com/hitechcloudvn/hitechcloud-domain-laravel) |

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

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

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

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `domains` | [Đăng ký tên miền](https://hitechcloud.vn/ten-mien) | `ten-mien` |
| `dns-zone` | [DNS Zone](https://hitechcloud.vn/ten-mien) | `dns-zone` |

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `domains` | GET | `/whois/{domain}` | WHOIS tên miền |
| `domains` | GET | `/domain` | Liệt kê tên miền |
| `domains` | GET | `/domain/{id}` | Chi tiết tên miền |
| `domains` | GET | `/domain/name/{name}` | Chi tiết tên miền theo tên |
| `domains` | GET | `/domain/{id}/ns` | Xem nameserver |
| `domains` | PUT | `/domain/{id}/ns` | Đổi nameserver |
| `domains` | GET | `/domain/{id}/epp` | Lấy mã EPP |
| `domains` | POST | `/domain/{id}/sync` | Đồng bộ tên miền |
| `domains` | GET | `/domain/{id}/reglock` | Xem trạng thái khoá tên miền |
| `domains` | PUT | `/domain/{id}/reglock` | Khoá/mở khoá tên miền |
| `domains` | PUT | `/domain/{id}/idprotection` | Bật/tắt ẩn thông tin chủ thể |
| `domains` | GET | `/domain/{id}/contact` | Xem thông tin liên hệ |
| `domains` | PUT | `/domain/{id}/contact` | Cập nhật thông tin liên hệ |
| `domains` | GET | `/domain/{id}/emforwarding` | Xem chuyển tiếp email |
| `domains` | PUT | `/domain/{id}/emforwarding` | Cập nhật chuyển tiếp email |
| `domains` | PUT | `/domain/{id}/forwarding` | Cập nhật chuyển tiếp tên miền |
| `domains` | GET | `/domain/{id}/autorenew` | Xem trạng thái tự gia hạn |
| `domains` | PUT | `/domain/{id}/autorenew` | Bật/tắt tự gia hạn **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | POST | `/domain/lookup` | Kiểm tra tên miền còn trống |
| `domains` | GET | `/domain/order` | Danh sách TLD |
| `domains` | POST | `/domain/order` | Đặt mua tên miền **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | GET | `/domain/order/{id}/form` | Dữ liệu bổ sung theo TLD |
| `domains` | POST | `/domain/{id}/renew` | Gia hạn tên miền **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `domains` | GET | `/domain/{id}/dnssec/fetch` | Lấy khoá DNSSEC từ nameserver |
| `domains` | GET | `/whoislookup/{domain}` | Tra cứu WHOIS |
| `domains` | GET | `/domain/{id}/documents` | Xem hồ sơ |
| `dnsManage` | POST | `/domain/{id}/reg` | Đăng ký nameserver con |
| `dnsManage` | GET | `/domain/{id}/dns` | Bản ghi DNS |
| `dnsManage` | POST | `/domain/{id}/dns` | Tạo bản ghi DNS |
| `dnsManage` | PUT | `/domain/{id}/dns/{index}` | Sửa bản ghi DNS |
| `dnsManage` | DELETE | `/domain/{id}/dns/{index}` | Xoá bản ghi DNS |
| `dnsManage` | GET | `/domain/{id}/dns/types` | Các loại bản ghi DNS |
| `dnsManage` | GET | `/domain/{id}/dnssec/flags` | Danh sách flag khả dụng |
| `dnsManage` | GET | `/domain/{id}/dnssec` | Danh sách khoá DNSSEC |
| `dnsManage` | PUT | `/domain/{id}/dnssec` | Thêm khoá DNSSEC |
| `dnsManage` | DELETE | `/domain/{id}/dnssec/{key}` | Xoá khoá DNSSEC |
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `dns` | GET | `/dns` | Liệt kê vùng DNS |
| `dns` | POST | `/service/{service_id}/dns` | Thêm vùng DNS |
| `dns` | GET | `/service/{service_id}/dns` | Liệt kê DNS của dịch vụ |
| `dns` | GET | `/service/{service_id}/dns/{zone_id}` | Chi tiết vùng DNS |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}` | Xoá vùng DNS **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `dns` | POST | `/service/{service_id}/dns/{zone_id}/records` | Thêm bản ghi DNS |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Sửa bản ghi DNS |
| `dns` | DELETE | `/service/{service_id}/dns/{zone_id}/records/{record_id}` | Xoá bản ghi DNS **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `dns` | PUT | `/service/{service_id}/dns/{zone_id}/comment` | Ghi chú cho vùng DNS |
| `clouDns` | GET | `/service/{id}/cloudns/zones` | Liệt kê vùng DNS |
| `clouDns` | GET | `/service/{id}/cloudns/zone/{domain}/records` | Liệt kê bản ghi trong vùng |
| `clouDns` | POST | `/service/{id}/cloudns/zone/{domain}/record` | Thêm bản ghi DNS |
| `clouDns` | PUT | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Sửa bản ghi DNS |
| `clouDns` | DELETE | `/service/{id}/cloudns/zone/{domain}/record/{record}` | Xoá bản ghi DNS **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `willExpired` | GET | `/willexpired` | Liệt kê tên miền sắp hết hạn |
| `willExpired` | GET | `/willexpired/summary` | Tổng hợp sắp hết hạn |
| `willExpired` | GET | `/willexpired/config` | Cấu hình module |
| `willExpired` | GET | `/willexpired/invoices` | Hoá đơn gia hạn đang mở |
| `willExpired` | GET | `/willexpired/requests` | Nhật ký yêu cầu gia hạn |
| `willExpired` | GET | `/willexpired/export` | Xuất toàn bộ |
| `willExpired` | GET | `/willexpired/{type}/{id}` | Chi tiết một mục |
| `willExpired` | POST | `/willexpired/{type}/{id}/renew` | Gia hạn **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `willExpired` | GET | `/willexpired/{type}/{id}/autorenew` | Xem tự gia hạn |
| `willExpired` | PUT | `/willexpired/{type}/{id}/autorenew` | Bật/tắt tự gia hạn **(tác động thật, có thể tính phí hoặc không hoàn tác)** |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
