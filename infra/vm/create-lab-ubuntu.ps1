# Dựng lại VM lab-ubuntu từ đầu (Module 0). Chạy trong PowerShell trên Windows.
# Cần: VirtualBox 7.x, file ubuntu-24.04-server-cloudimg-amd64.ova (cloud-images.ubuntu.com),
#      và seed-lab-ubuntu.iso tạo từ thư mục seed/ (ISO nhãn "cidata": user-data, meta-data, network-config).
$vb  = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"
$dir = "$env:USERPROFILE\lab-images"

# 1. Nhập ảnh Ubuntu cloud thành VM
& $vb import "$dir\ubuntu-24.04-server-cloudimg-amd64.ova" --vsys 0 --vmname lab-ubuntu

# 2. Card 1 = NAT (ra Internet), card 2 = host-only (laptop gọi vào). MAC cố định để network-config nhận đúng card.
& $vb modifyvm lab-ubuntu --memory 2048 --cpus 2 `
    --nic1 nat --macaddress1 080027AA0001 `
    --nic2 hostonly --hostonlyadapter2 "VirtualBox Host-Only Ethernet Adapter" --macaddress2 080027AA0010 `
    --graphicscontroller vmsvga --audio-enabled off `
    --paravirt-provider hyperv   # KVM làm VM treo lúc khởi động khi VirtualBox chạy qua Windows Hypervisor Platform

# 3. Gắn ổ seed để cloud-init đặt tên máy, user lab + SSH key, IP 192.168.56.10
& $vb storageattach lab-ubuntu --storagectl IDE --port 1 --device 0 --type dvddrive --medium "$dir\seed-lab-ubuntu.iso"

# 4. Bật máy không cần cửa sổ, rồi: ssh lab@192.168.56.10 'bash -s' < setup-lab-ubuntu.sh
& $vb startvm lab-ubuntu --type headless
