# Bước 1: Chọn image nền (Nginx bản nhẹ)
FROM nginx:alpine

# Bước 2: Copy các file code từ máy mình vào thư mục mặc định của Nginx trong container
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Bước 3: Thông báo Docker rằng container này sẽ chạy ở cổng 80
EXPOSE 80

# Bước 4: Chạy Nginx (Lệnh này đã có sẵn trong image nginx nên có thể bỏ qua, 
# nhưng viết vào cho rõ ràng)
CMD ["nginx", "-g", "daemon off;"]