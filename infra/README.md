# infra: dựng lab

## Module 0: VM `lab-ubuntu`

| | |
|---|---|
| Máy ảo | Ubuntu 24.04 (cloud image) trên VirtualBox, 2 CPU, 2 GB RAM |
| Mạng | card 1 NAT (ra Internet), card 2 host-only `192.168.56.10/24` |
| Đăng nhập | `ssh lab@192.168.56.10`, chỉ bằng SSH key (tắt đăng nhập mật khẩu) |
| Lễ tân | nginx nghe `0.0.0.0:80`, chuyển `shop.lab` vào web app (`nginx/shop.conf`) |
| Nhân viên | web app `python3 -m http.server` chỉ nghe `127.0.0.1:8000` (`vm/webapp.service`) |

Laptop phân giải `shop.lab` nhờ dòng `192.168.56.10 shop.lab` trong file hosts của Windows (WSL2 tự chép sang).

Dựng lại từ đầu: `vm/create-lab-ubuntu.ps1`, rồi `ssh lab@192.168.56.10 'bash -s' < vm/setup-lab-ubuntu.sh`.
