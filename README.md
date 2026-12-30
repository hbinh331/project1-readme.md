# README.md - Website đọc sách online

> Website đọc sách online đơn giản, triển khai bằng LEMP stack

## Giới thiệu
Project áp dụng LEMP stack (Linux, Nginx, MySQL, PHP) để xây dựng website cho phép người dùng xem danh sách và đọc sách trực tiếp trên trình duyệt, không cần tài khoản.

## Cấu trúc thư mục
```text
├── database/           # Kết nối database và các file SQL
├── images/             # Ảnh bìa sách
├── includes/           # Phần dùng chung: header, navbar, footer
├── style/              # CSS, màu theme sáng/tối
│
├── index.php           # Danh sách sách
├── book.php            # Chi tiết sách và mục lục
├── read.php            # Trang đọc từng chương
│
└── README.md
```

## Chức năng
- Xem danh sách sách
- Xem chi tiết sách và mục lục
- Đọc sách theo từng chương, chuyển chương trước/sau
- Đổi theme sáng/tối, ghi nhớ lựa chọn của người dùng
- Giao diện hiển thị tốt trên máy tính và điện thoại

### Khác
- Chống SQL injection bằng prepared statement
- Chống XSS bằng hàm `htmlspecialchars()`

## Công nghệ
- PHP: Xử lý logic phía server
- MySQL: Quản lý cơ sở dữ liệu
- Nginx: Web server phục vụ và triển khai ứng dụng
- Linux (Ubuntu): Môi trường phát triển và triển khai
- HTML: Cấu trúc trang web
- Bootstrap, CSS: Giao diện
- JavaScript: Đổi theme sáng/tối

## Cơ sở dữ liệu
```text
BOOKS (bookID, title, author, description, cover)
  │ 1
  │
  │ n
CHAPTERS (chapterID, bookID, chapterNumber, title, content)
```

## Kiến trúc
```text
         HTTP Request
              │
              ▼
            Nginx
              │
      ┌───────┴───────┐
      ▼               ▼
  File tĩnh        PHP-FPM
  (ảnh, CSS)          │
                      ▼
                Ứng dụng PHP
                      │
                      ▼
                    MySQL
```

## Hướng dẫn cài đặt
Đã thử trên Ubuntu 24.04.

**1. Cài LEMP stack**
```bash
sudo apt update
sudo apt install git nginx mysql-server php-fpm php-mysql
```

**2. Tải project**
```bash
sudo git clone https://github.com/hbinh331/project1-readme.md.git /var/www/readme-md
cd /var/www/readme-md
```

**3. Tạo database, user và nạp dữ liệu**
```bash
sudo mysql < database/init.sql
sudo mysql --default-character-set=utf8mb4 < database/insert.sql
```
Nếu dùng mật khẩu khác, sửa trong cả `database/init.sql` và `database/connectdb.php` trước khi chạy.

**4. Cấu hình Nginx**

Tạo file `/etc/nginx/sites-available/readme-md`:
```nginx
server {
    listen 80;
    server_name readme-md.localhost;
    root /var/www/readme-md;
    index index.php;

    location / {
        try_files $uri $uri/ =404;
    }

    # Chặn truy cập trực tiếp vào file nội bộ
    location ^~ /database/ { deny all; }
    location ^~ /includes/ { deny all; }
    location ~ /\. { deny all; }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php-fpm.sock;
    }
}
```

Bật site:
```bash
sudo ln -s /etc/nginx/sites-available/readme-md /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

**5. Mở website**

Truy cập http://readme-md.localhost
