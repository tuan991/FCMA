# FCMA

![Bộ nhận diện FCMA — hình minh họa](docs/assets/fcma-cover.png)

**Góc làm việc Windows 11 mang phong cách của bạn.** Dock, Dynamic Island, Launchpad, bảng điều khiển nhanh và widget trên desktop.

[English](README.md) · [Tải bản phát hành](https://github.com/tuan991/FCMA/releases) · [Hướng dẫn build](docs/BUILD.md)

## Nâng cấp trong FCMA 0.2

- Logo chữ F, biểu tượng ứng dụng và bộ nhận diện FCMA mới.
- Ba phong cách chọn nhanh: **Aurora** — kính tối và tím; **Pearl** — kính mờ sáng; **Midnight** — nền tối trầm.
- Vào **Cài đặt → Giao diện → Chủ đề** để chọn. Preset chỉ đổi phần hiển thị, giữ nguyên phím tắt, ngôn ngữ, kích thước Dock và thiết lập riêng tư. Tùy chỉnh tiếp sẽ bỏ trạng thái chọn preset.
- Cửa sổ cài đặt rộng hơn, nền xanh đêm và bảng màu dịu hơn.
- Mặc định tiếng Việt ở lần mở đầu tiên; có thể chuyển sang tiếng Anh.
- Thư mục cấu hình, định danh bộ cài và địa chỉ cập nhật riêng.

## Sử dụng

![Giao diện Aurora chạy thực tế trên Windows](docs/assets/fcma-aurora.png)

[Xem Pearl](docs/assets/fcma-pearl.png) · [Xem Midnight](docs/assets/fcma-midnight.png)

Tải ZIP portable ở Releases, giải nén toàn bộ rồi mở `fcma.exe`. Giữ `fcma-guard.exe`, font và thư mục thương hiệu đi kèm. Bản build chưa ký số. Phiên bản FCMA đầu tiên là bản xem trước; chưa xác minh tương thích Windows 10.

Cấu hình được lưu ở `%APPDATA%\FCMA`, không ghi đè cấu hình Azr. Tự khởi động, thay thế taskbar, lịch sử clipboard, lời nhạc trực tuyến và chia sẻ LAN vẫn cần bật riêng. Nên thoát Azr trước khi chạy FCMA để tránh trùng tính năng desktop.

## Build từ mã nguồn

Cần Rust và bộ công cụ MSVC/Windows SDK:

```powershell
cargo test --locked --workspace
./build.ps1
```

## Nguồn gốc và giấy phép

FCMA là bản tùy biến phi thương mại từ [Azr của Ericismee](https://github.com/Ericismee/Azr), do tuan991 quản lý kho này. Giữ nguyên lịch sử Git, tác giả gốc và [PolyForm Noncommercial 1.0.0](LICENSE.md). Đổi tên không làm thay đổi điều kiện phi thương mại của dự án.

Ảnh chụp và tài liệu lịch sử của Azr là tư liệu gốc. Thư mục `site/` là trang ủng hộ tác giả gốc, không phải trang thanh toán FCMA; workflow triển khai trang này đã được tắt.
