<div align="center">
  <img src="assets/app_icon.png" alt="SuperRackTools 应用图标" width="112" />
  <h1>SuperRackTools</h1>
  <p><strong>便捷批量编辑 SuperRack 会话</strong></p>
  <p>
    <img src="https://img.shields.io/badge/平台-macOS%20%7C%20Windows-5265a8" alt="macOS 与 Windows" />
    <img src="https://img.shields.io/badge/架构-Apple%20Silicon%20%7C%20Intel%20%7C%20ARM64-357a68" alt="支持的处理器架构" />
    <img src="https://img.shields.io/badge/许可证-GPL--3.0-7c5aa6" alt="GNU GPL v3.0" />
  </p>
  <p><strong>中文</strong> | <a href="README.en.md">English</a></p>
</div>

SuperRackTools 是一款用于编辑 Waves SuperRack `.sprk` 会话的桌面工具。你可以集中整理通道名称、批量调整 Snapshot 状态和管理 User Presets，再将结果保存为一个新的会话文件。
<a href="assets/screenshots/home-empty.png"><img src="assets/screenshots/home-empty.png" alt="SuperRackTools 空白首页" width="100%" /></a>

## 功能

<table>
  <tr>
    <td width="50%" align="center">
      <a href="assets/screenshots/create-session.png"><img src="assets/screenshots/create-session.png" alt="新建工程界面，可导入通道名称和 Snapshot 名称" width="100%" /></a>
      <br /><strong>新建工程</strong><br />从纯文本或 CSV 导入通道名称，并可选添加多个 Snapshot。
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/channel-names.png"><img src="assets/screenshots/channel-names.png" alt="通道名称批量编辑界面" width="100%" /></a>
      <br /><strong>通道名称</strong><br />批量添加前后缀、编号、查找替换，或粘贴 Excel 单列内容。
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <a href="assets/screenshots/status-matrix.png"><img src="assets/screenshots/status-matrix.png" alt="Snapshot 状态矩阵界面" width="100%" /></a>
      <br /><strong>状态矩阵</strong><br />集中查看并批量调整 Rack 开关、Recall Safe 和插件 Bypass。
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/user-presets.png"><img src="assets/screenshots/user-presets.png" alt="User Presets 管理界面" width="100%" /></a>
      <br /><strong>用户预设</strong><br />重排、复制、重命名或删除用户预设，也可从 XPS 文件导入或导出。
    </td>
  </tr>
</table>

## 安心编辑

- **原文件保留**：编辑结果保存为新 `.sprk` 文件，不会覆盖打开的原始会话。
- **保存前检查**：写入完成后会检查 SQLite 完整性和外键关系。
- **避免编辑占用中的会话**：会检查 WAL、SHM 和 journal 文件，提示可能仍被 SuperRack 使用的数据库。

## 下载与安装

前往项目的 [Releases 页面](../../releases/latest)，按系统和处理器架构选择版本：

- **macOS**：下载 Universal DMG，打开后将 SuperRackTools 拖到“应用程序”。该版本同时支持 Apple Silicon 和 Intel Mac。
- **Windows x64 / ARM64**：下载对应架构的 MSI 安装包并运行，安装完成后从开始菜单启动。也可下载 ZIP 便携版，解压后运行其中的 `SuperRackTools.exe`；请保留整个解压目录，因为程序还需要同目录的运行库和 `data/` 文件夹。

macOS 构建使用自签证书。首次打开时，macOS 可能提示无法验证开发者；请先确认应用来自项目的 Releases 页面。

## 快速开始

1. 启动 SuperRackTools，选择一个 `.sprk` 会话；在 macOS 上也可以从 Finder 直接用应用打开。
2. 在通道名称、状态编辑或 User Presets 区域完成修改。需要时可切换 Snapshot，或使用批量编辑功能。
3. 选择保存位置，将修改后的会话另存为新文件。
4. 在 SuperRack 中打开新文件并确认结果；原会话仍保持不变。

## 常见问题

**为什么不能直接保存回原文件？**

SuperRackTools 将结果保存为新文件，保留原会话作为恢复副本，也避免编辑时影响仍在使用中的工程。

**Windows 为什么不能只下载 EXE？**

Flutter 桌面应用还依赖 Flutter 运行库、插件和 `data/` 资源目录。请下载并解压完整 ZIP，再运行其中的 EXE。

**应用提示会话正在使用中怎么办？**

先在 SuperRack 中关闭该会话，再确认同目录没有关联的 `-wal`、`-shm` 或 journal 文件，然后重新打开。

**macOS 首次打开提示“无法验证开发者”、“移到废纸篓 / Move to Trash”怎么办？**

因为 macOS 安装包使用自签证书且未经过 Apple 公证（Notarization），首次启动时 Gatekeeper 会拦截：

1. 确保应用是从本项目的 [Releases 页面](../../releases/latest) 下载的。
2. 弹窗提示“无法验证”并显示“移到废纸篓（Move to Trash）”时，先点击**完成（Done）**（不要点移到废纸篓）。
3. 打开**系统设置 → 隐私与安全性**，向下滚动到“安全性”区域，点击 SuperRackTools 旁边的**仍要打开（Open Anyway）**，并输入系统密码确认即可。

或者你也可以在终端中移除隔离属性后再打开（请确认路径与你的实际安装位置一致）：

```bash
xattr -cr /Applications/SuperRackTools.app
```

**Windows 首次运行提示“Windows 已保护你的电脑”或浏览器拦截下载怎么办？**

因为 Windows 安装包和便携版未进行商业代码签名，Windows SmartScreen 或浏览器可能会弹出风险提示：

1. 确保文件是从本项目的 [Releases 页面](../../releases/latest) 下载的。
2. **浏览器下载拦截**（如 Edge / Chrome 提示“不常下载”）：在下载列表中点击更多操作，选择**保留（Keep）→ 仍然保留（Keep anyway）**。
3. **SmartScreen 蓝屏拦截**（提示“Windows 已保护你的电脑 / Windows protected your PC”）：点击**更多信息（More info）**，再点击**仍要运行（Run anyway）**即可。
4. **UAC 用户账户控制提示**：使用 MSI 安装包时系统会请求管理员权限以写入 `Program Files`，确认发布者为本地文件并来自官方 Releases 后点击**是**继续安装。

## 项目文档

- [更新日志](CHANGELOG.md)
- [GNU GPL-3.0 许可证](LICENSE)

## 法律声明

SuperRackTools 是独立的第三方开源工具，与 Waves Audio Ltd. 没有任何隶属、赞助、授权或背书关系。文中提及的 “Waves”、“SuperRack” 及相关名称与标识均归其各自权利人所有，仅用于说明兼容性。使用本工具修改会话文件前，请自行保留原始备份并确认符合你所使用的软件许可协议。
