# ADR 0001: Các quyết định ban đầu của lab

- **Trạng thái:** Đã chấp nhận
- **Ngày:** 2026-12-08

## Bối cảnh

Đề bài của mentor gồm 3 phần: dựng hạ tầng (app trên K8s + DB tách riêng, CI/CD), phát hiện xâm nhập sớm (có thể dùng AI), và phòng ngừa sau khi phát hiện. Đây là lab cá nhân để trình mentor và đưa lên CV, nên người học tự quyết định. Thời gian: 10 tuần, máy là laptop Windows 11 Home.

## Quyết định

1. **Trọng tâm:** chạy được trọn vòng tấn công → phát hiện → AI → duyệt → chặn trước, làm đẹp sau. Thiếu thời gian thì cắt Isolation Forest và bớt kỹ thuật tấn công, không cắt AI copilot hay vòng GitOps.
2. **Repo:** public trên GitHub cá nhân. Chỉ dữ liệu giả, không có thông tin công ty. Secret nằm trong GitHub Secrets hoặc `.env` không commit.
3. **Nơi chạy lab:** laptop, WSL2 + VirtualBox. Windows 11 Home không có Hyper-V nên không dùng Multipass. Kali và Wazuh chỉ bật từ module 4 để tiết kiệm RAM.
4. **LLM:** Ollama chạy local, gọi qua một lớp provider chung.
5. **Nền tảng CI/CD:** GitHub Actions + GHCR + ArgoCD.

## Các phương án đã cân nhắc

- Multipass thay VirtualBox: gọn hơn nhưng cần Hyper-V, không có trên bản Home.
- LLM qua API (Claude, GPT): mạnh hơn nhưng log rời khỏi lab và tốn tiền. Giữ lớp provider chung để so sánh sau.
- GitLab CI: phổ biến ở doanh nghiệp, nhưng GitHub miễn phí cho repo public và dễ cho nhà tuyển dụng xem. Khái niệm CI/CD dùng lại được.

## Hệ quả

- Tốt: không tốn tiền, log không rời lab, repo xem được công khai, demo được trọn vòng sớm.
- Đánh đổi: model local nhỏ hơn nên prompt phải chặt và phải đo tỉ lệ đúng; RAM laptop giới hạn số VM chạy cùng lúc.
