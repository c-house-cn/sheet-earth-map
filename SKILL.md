---
name: sheet-earth-map
description: Excel秒升维3D飞线地球看板 — 把灰扑扑的Excel区域营收与物流明细表一键升维成60fps旋转3D点阵发光地球与实时脉冲贸易飞线大屏。支持一键部署到 Windows / macOS 桌面并创建快捷方式，内置多 Agent 鼠标蜂群可视化模式与零依赖离线运行。
---

# Excel秒升维3D飞线地球看板 (`c-house-cn/sheet-earth-map`)

## 适用场景
当用户要求部署、安装或启动 `c-house-cn/sheet-earth-map`（Excel秒升维3D飞线地球看板）到电脑桌面并创建快捷方式时，按以下步骤零配置完成：

## 自动部署步骤（Windows / 豆包工作本地电脑模式）
1. 将本仓库下载或 `git clone https://github.com/c-house-cn/sheet-earth-map.git` 到本地目录（例如 `$HOME\DoubaoApps\sheet-earth-map`）；
2. 在仓库目录执行一键桌面部署脚本：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install_to_desktop.ps1
   ```
3. 脚本会自动在电脑桌面上创建 **「Excel秒升维3D飞线地球看板.lnk」** 快捷方式，并以独立无边框桌面窗口启动应用（纯本地离线 HTML5/Canvas，零报毒、零额外费用）。
