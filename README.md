# SentinelOps

Lab DevSecOps cá nhân: một ứng dụng web chạy trên Kubernetes biết **phát hiện kẻ tấn công và chặn lại**.

```
tấn công → phát hiện (luật + AI) → AI tóm tắt tiếng Việt → người duyệt trên Telegram
        → commit chặn vào repo GitOps → ArgoCD áp NetworkPolicy
```

- **Purple Team Lab:** kịch bản tấn công viết thành code, gắn mã MITRE ATT&CK, đo MTTD/MTTR.
- **AI SOC Copilot:** LLM chạy local (Ollama), lấy ngữ cảnh từ Loki, chỉ đề xuất hành động trong allow-list.
- **Ứng phó qua GitOps:** chặn là một commit, gỡ chặn là `git revert`.

Cấu hình cluster nằm ở repo riêng: `sentinelops-gitops`.

> Lab học tập. Chỉ dùng dữ liệu giả, chỉ tấn công máy trong lab của chính mình (mạng host-only).

## Tiến độ

| Module | Nội dung | Trạng thái |
|---|---|---|
| 0 | Nền móng: VM, mạng, nginx reverse proxy, Git | đang làm |
| 1 | App FastAPI + container | |
| 2 | Kubernetes (k3s) + PostgreSQL trên VM riêng | |
| 3 | CI/CD theo GitOps | |
| 4 | Purple Team: tấn công và phát hiện | |
| 5 | AI SOC Copilot | |
| 6 | Ứng phó qua GitOps | |
| 7 | Game day + tổng kết | |

## Cấu trúc

```
docs/decisions/   ADR: chọn gì, vì sao
infra/            cấu hình dựng lab (VM, nginx, ...)
```
