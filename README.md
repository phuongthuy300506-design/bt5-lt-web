# Bài Tập 5 - Lập Trình Web (Spring Boot 4 + JSP/JSTL)

## Yêu cầu 1: Đăng ký, Đăng nhập, Đăng xuất
- **Đăng ký tài khoản** (`/register`): Kiểm tra hợp lệ dữ liệu đầu vào, chống trùng lặp `username` / `email` (không phân biệt hoa/thường), mã hóa mật khẩu SHA-256 trước khi lưu database.
- **Đăng nhập** (`/login`): Đăng nhập bằng `username` hoặc `email`, kiểm tra mật khẩu băm SHA-256, kiểm tra trạng thái tài khoản, hỗ trợ Remember Me cookie và lưu thông tin vào `HttpSession`.
- **Đăng xuất** (`/logout`): Hủy `HttpSession`, xóa cookie ghi nhớ và chuyển hướng về `/login?logout=success`.
- **Phân quyền & Bảo vệ route**: Sử dụng `AuthInterceptor` bảo vệ `/profile/**` và `/admin/**`.

## Tài khoản mẫu
- **Admin**: `admin` / `1234@a$`
- **Manager**: `manager` / `1234@a$`
- **User**: `user` / `1234@a$`

## Cách chạy
```bash
mvn spring-boot:run
```
Hoặc nhấp đúp `CHAY WEB.bat`.
