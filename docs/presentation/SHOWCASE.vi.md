<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Domains & DNS"></p>

# Showcase: SDK HiTechCloud Domains & DNS

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đăng ký, gia hạn, trỏ tên miền và sửa vùng DNS qua User API của HiTechCloud.

Tải về: [PowerPoint](hitechcloud-domain-sdk-vi.pptx) · [PDF](hitechcloud-domain-sdk-vi.pdf)

## Bớt quên gia hạn

| Trước đây | Với dự án này |
| --- | --- |
| Có người phải canh ngày hết hạn trên lịch | Nhóm willExpired liệt kê tên miền sắp hết hạn và mở hoá đơn gia hạn |
| Đổi nameserver cho ba mươi tên miền mất cả buổi chiều | Một script ngắn cập nhật từng tên và báo lỗi nếu có |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Từ tìm tên đến bản ghi DNS

<img src="images/features-vi.png" alt="Kiểm tra tên và TLD; Đặt mua và gia hạn; Thiết lập tên miền; Vùng DNS và DNSSEC; Cho cả máy chủ và di động; Sandbox OTE">

## Đăng ký tên miền bằng code

<img src="images/flow-vi.png" alt="Kiểm tra tên → Thử trên OTE → Đặt mua → Trỏ tên miền">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 69 endpoint |
| Nhóm endpoint: 6 | services, domains, dnsManage, dns, clouDns, willExpired |
| hitechcloud-domain-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Nên biết trước

- **Đặt mua là tốn tiền.** Đăng ký và gia hạn tạo hoá đơn thật khi không dùng sandbox OTE
- **Không phải API đại lý.** Đại lý có hợp đồng API nên dùng SDK HiTechCloud Registrar
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-domain-sdk-vi.pdf)
