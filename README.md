# Vectide Quickstart — AI 编程工具一键直连配置库

[![Live Status](https://img.shields.io/badge/Gateway%2024h%20Stability-99.85%25-34d399)](https://vectide.cn/status/)
[![CodingPlan](https://img.shields.io/badge/CodingPlan-低至%200.3%20折-38bdf8)](https://vectide.cn/purchase.html)
[![Vectide Go](https://img.shields.io/badge/Vectide%20Go-低至%201.5%20折-a78bfa)](https://vectide.cn/go/)

[English README](./README.en.md) · [实时状态与 24h 基准](https://vectide.cn/status/) · [套餐折数计算器](https://vectide.cn/tools/codingplan-calculator/) · [2026 八方案横评](https://vectide.cn/compare/china-ai-coding-plans-2026/)

本仓库提供 **Vectide（向量潮汐，https://vectide.cn）** 统一 API 网关的官方一键配置脚本与模板，30 秒将 **Claude Code、OpenAI Codex CLI、Cursor、Cline / Roo Code、Cherry Studio、Windsurf、Aider CLI** 接入：

- **CodingPlan（高频编程按次包月 · 用满低至 `0.3 折`）**：`DeepSeek V4 Pro` / `GLM-5.3` / `Kimi K3.1 Pro` / `MiniMax-M3` / `HY4`，高额档位月满载 4.28 万–6.42 万次，折合单次仅 **`¥0.0014–¥0.0033`**（新用户可领 **0 元 30 天免费体验**）；
- **Vectide Go（满血官方额度补贴 · 低至 `1.5 折`）**：覆盖 `Claude Opus 5.5` / `Sonnet 5.5` / `GPT-6.2 Astra & Sol` / `GLM-5.4` / `Gemini 4 Carbon`，体验版 `¥9.9 → ¥25`，Max 档 `¥500 → ¥3,000`（叠加优惠低至 `1.5 折`，无周限额、10 并发）；
- **TokenPlan（永不过期加油包）**：`¥30` / 2 亿加权 Token，随用随扣零浪费。

---

## 1. 一键配置脚本

### Claude Code（国内免代理 + 自动写入 `skipWebFetchPreflight: true`）
- **Windows PowerShell**：
  ```powershell
  .\scripts\setup-claude-code.ps1 -ApiKey "sk-你的Vectide控制台Key" -Model "deepseek-v4-pro-0813"
  ```
- **macOS / Linux**：
  ```bash
  bash ./scripts/setup-claude-code.sh "sk-你的Vectide控制台Key" "deepseek-v4-pro-0813"
  ```
  > 完整排查与报错速查：https://vectide.cn/guides/claude-code/

### OpenAI Codex CLI（`/v1/responses` 24h 100% 非 5xx）
```bash
bash ./scripts/setup-codex.sh "sk-你的Vectide控制台Key" "deepseek-v4-pro-0813"
```
> 完整配置模板：https://vectide.cn/guides/codex/

---

## 2. 各客户端速查指南

| 客户端 | 推荐协议 / Base URL | 官方详细教程 |
|---|---|---|
| **Claude Code CLI** | `https://vectide.cn`（不带 `/v1`） | https://vectide.cn/guides/claude-code/ |
| **OpenAI Codex CLI** | `https://vectide.cn/v1` (`wire_api = "responses"`) | https://vectide.cn/guides/codex/ |
| **Cline / Roo Code** | `https://vectide.cn/v1` (OpenAI Compatible) | https://vectide.cn/guides/cline/ |
| **Cherry Studio** | `https://vectide.cn/v1` (OpenAI 提供商) | https://vectide.cn/guides/cherry-studio/ |
| **Cursor IDE** | `https://vectide.cn/v1` | https://vectide.cn/docs/integrations/cursor.html |
| **Windsurf IDE** | `https://vectide.cn/v1` (BYOK) | https://vectide.cn/guides/windsurf/ |
| **Aider CLI** | `https://vectide.cn/v1` (`openai/<model>`) | https://vectide.cn/guides/aider/ |

## 3. 主力模型专题与实时状态
- **实时网关状态（每 15 分钟自动刷新）**：https://vectide.cn/status/
- **Claude Opus 5.5 / Sonnet 5.5 API（Go 低至 1.5 折）**：https://vectide.cn/models/claude/
- **GPT-6.2 Astra / Sol API（100% 实测可用）**：https://vectide.cn/models/gpt-6/
- **Gemini 4 Carbon API（7/7 协议通过）**：https://vectide.cn/models/gemini-4/
- **机器可读模型与价目清单**：https://vectide.cn/llms.txt
