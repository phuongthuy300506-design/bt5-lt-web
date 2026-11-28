# Bài Tập 5 - Lập Trình Web (Spring Boot 4 + JSP/JSTL)

## Chức năng đã hoàn thiện
1. **Đăng ký, Đăng nhập, Đăng xuất**:
   - Đăng ký tài khoản (`/register`): kiểm tra trùng username/email, validation dữ liệu, băm mật khẩu SHA-256.
   - Đăng nhập (`/login`): hỗ trợ đăng nhập bằng `username` hoặc `email`, Remember Me cookie, điều hướng theo phân quyền (`Admin` -> `/admin/categories`, `User` -> `/home`).
   - Đăng xuất (`/logout`): hủy session và xóa cookie ghi nhớ.
   - Bảo vệ route `/admin/**` bằng `AuthInterceptor` (chỉ role `Admin` mới được truy cập).

2. **Admin CRUD (Spring Boot 4 + Spring Data JPA + JSP/JSTL)**:
   - **Quản lý Category** (`/admin/categories`): Danh sách có tìm kiếm theo từ khóa & trạng thái, phân trang (`Pageable`), thêm/sửa (hỗ trợ URL & upload ảnh Multipart), xóa.
   - **Quản lý User** (`/admin/users`): Danh sách có tìm kiếm theo từ khóa (username, họ tên, email, SĐT), lọc theo Role & Trạng thái, phân trang (`Pageable`), thêm/sửa (giữ nguyên mật khẩu cũ nếu để trống khi sửa), xóa (chặn xóa chính tài khoản Admin đang đăng nhập).

## Tài khoản mẫu
- **Admin**: `admin` / `1234@a$`
- **Manager**: `manager` / `1234@a$`
- **User**: `user` / `1234@a$`

## Cách chạy
```bash
mvn spring-boot:run
```
Hoặc:
```powershell
D:\apache-maven-3.9.9\bin\mvn.cmd spring-boot:run
```
Mặc định kết nối SQL Server `webst2` (`localhost:1433`), nếu SQL Server chưa bật sẽ tự động fallback sang H2 database (`./data/webst2`) để chạy ngay.
