<div align="center">

<img src="docs/assets/fcma-cover.png" alt="FCMA — Không gian làm việc kính công nghệ cho Windows 11" width="100%" />

<br />
<br />

<img src="docs/assets/readme-logo.png" alt="Logo FCMA" width="88" />

# FCMA

**Không gian làm việc kính công nghệ cho Windows 11 — xây dựng thuần bằng Rust & DirectComposition.**

[![Phiên bản](https://img.shields.io/badge/phiên%20bản-0.3.0-00E5FF?style=for-the-badge&labelColor=0A1022)](https://github.com/tuan991/FCMA/releases)
[![Nền tảng](https://img.shields.io/badge/Windows%2011-x64-6366F1?style=for-the-badge&logo=windows11&logoColor=white&labelColor=0A1022)](https://github.com/tuan991/FCMA/releases)
[![Rust](https://img.shields.io/badge/Rust-Native%20GPU-A855F7?style=for-the-badge&logo=rust&logoColor=white&labelColor=0A1022)](Cargo.toml)
[![Giấy phép](https://img.shields.io/badge/Giấy%20phép-PolyForm%20Noncommercial-10B981?style=for-the-badge&labelColor=0A1022)](LICENSE.md)

<p>
  <a href="README.md"><strong>English</strong></a> ·
  <a href="https://github.com/tuan991/FCMA/releases"><strong>Tải bản phát hành</strong></a> ·
  <a href="docs/BUILD.md"><strong>Hướng dẫn build</strong></a> ·
  <a href="FCMA-CHANGES.md"><strong>Nhật ký thay đổi</strong></a>
</p>

</div>

---

## Nâng cấp trong FCMA 0.3 — Phiên bản Cyber Glass

- **Bộ nhận diện công nghệ FCMA mới:** Biểu tượng chữ **F** vát góc hiện đại trên nền kính tối vi mạch với viền sáng chuyển sắc xanh cyan → tím neon, kèm file `.ico` đa độ phân giải, PNG trong suốt và SVG vector.
- **Phong cách `Cyber` mới (Mặc định lần mở đầu):** Bề mặt kính đen sâu (`#080C16`) kết hợp điểm nhấn xanh cyan công nghệ (`#00C8FF`) và đường viền kính phát sáng tinh tế.
- **Giao diện Cài đặt Cyber Glass hoàn toàn mới:** Thẻ cài đặt kính mờ có viền sáng hairline, thanh điều hướng sidebar có vạch phát sáng chọn mục, huy hiệu logo FCMA tích hợp ở chân sidebar và bảng màu biểu tượng công nghệ đồng bộ.
- **4 phong cách chuyển nhanh:** Chọn **Cyber**, **Aurora**, **Pearl**, hoặc **Midnight** trong **Cài đặt → Giao diện → Chủ đề** — giữ nguyên phím tắt, ngôn ngữ, kích thước Dock và thiết lập riêng tư.
- **Hiệu năng thuần Rust:** Tăng tốc phần cứng bằng DirectComposition, không dùng Electron, hỗ trợ song ngữ Việt / Anh ngay từ lần mở đầu.

---

## Tính năng nổi bật

| Thành phần | Mô tả |
| :--- | :--- |
| **Dock kính lỏng** | Phóng to mượt khi rê chuột, tùy chỉnh độ mờ/độ trong/bo góc, ngăn Tải xuống, ứng dụng gần đây và tự ẩn thông minh. |
| **Dynamic Island** | Điều khiển nhạc & sóng âm, lời bài hát đồng bộ, theo dõi tệp tải xuống, kệ kéo thả và chia sẻ nhanh qua LAN. |
| **Thanh menu & Bảng điều khiển** | Thanh trạng thái tối giản với logo FCMA, Wi-Fi, bộ trộn âm thanh, thông số pin và Control Center. |
| **Launchpad & Tìm kiếm nhanh** | Khởi chạy ứng dụng toàn màn hình mượt mà, tìm tệp/ứng dụng tức thì và lịch sử clipboard tùy chọn. |
| **Quản lý cửa sổ & Góc màn hình** | Trình chuyển cửa sổ Alt+Tab trực quan, Stage Manager và 4 góc màn hình gán tác vụ nhanh. |
| **Tiện ích Desktop (Widgets)** | Widget Lịch, Đồng hồ, Pin và Thông số hệ thống dạng kính trong suốt căn lưới tự động. |

---

## Xem trước 4 giao diện thực tế

<table>
  <tr>
    <td align="center" width="50%">
      <strong>Cyber</strong> — Kính tối obsidian &amp; xanh cyan công nghệ<br />
      <img src="docs/assets/fcma-cyber.png" alt="Giao diện FCMA Cyber" width="100%" />
    </td>
    <td align="center" width="50%">
      <strong>Aurora</strong> — Kính tối &amp; tím neon<br />
      <img src="docs/assets/fcma-aurora.png" alt="Giao diện FCMA Aurora" width="100%" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Pearl</strong> — Kính mờ sáng tinh khiết<br />
      <img src="docs/assets/fcma-pearl.png" alt="Giao diện FCMA Pearl" width="100%" />
    </td>
    <td align="center" width="50%">
      <strong>Midnight</strong> — Nền tối trầm tối giản<br />
      <img src="docs/assets/fcma-midnight.png" alt="Giao diện FCMA Midnight" width="100%" />
    </td>
  </tr>
</table>

---

## Cài đặt nhanh

1. Tải tệp `FCMA-0.3.0-portable.zip` mới nhất tại [GitHub Releases](https://github.com/tuan991/FCMA/releases).
2. Giải nén toàn bộ vào thư mục cố định (ví dụ `%LOCALAPPDATA%\Programs\FCMA`), giữ nguyên `fcma.exe`, `fcma-guard.exe`, `vcruntime140*.dll`, `fonts/` và `brand/` cùng nhau.
3. Mở `fcma.exe` (hoặc chạy kèm `--open-settings` để mở thẳng cửa sổ Cài đặt).

> **Riêng tư mặc định:** Cấu hình được lưu cục bộ tại `%APPDATA%\FCMA`. Các tính năng tự khởi động, thay thế taskbar, lịch sử clipboard, lời nhạc trực tuyến và chia sẻ LAN đều tắt mặc định cho đến khi bạn tự bật.

---

## Build từ mã nguồn

Cần **Windows 11 x64**, **Rust stable**, **Visual Studio C++ x64 Build Tools** và **Windows SDK**:

```powershell
git clone https://github.com/tuan991/FCMA.git
cd FCMA
cargo test --locked --workspace
./build.ps1
```

Script tự chạy kiểm thử, build bản release tối ưu kèm Control Flow Guard và đóng gói tệp ZIP portable cùng `SHA256.json` trong `dist/`. Xem thêm [docs/BUILD.md](docs/BUILD.md) để đóng gói bộ cài Inno Setup (`packaging/installer.iss`).

---

## Giấy phép

FCMA được phát hành theo giấy phép [PolyForm Noncommercial License 1.0.0](LICENSE.md). Xem thêm các thông báo bên thứ ba tại [legal/THIRD-PARTY-LICENSES.md](legal/THIRD-PARTY-LICENSES.md).
