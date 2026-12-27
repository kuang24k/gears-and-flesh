# 齿轮与腐肉 0.51 测试版 · 公开脱敏客户端

适用于 **Minecraft Java 版 1.20.1 / Forge 47.4.10** 的测试版整合包分发页。

> 这是玩家自建的公开脱敏副本与安装说明，不是官方发布页。整合包原作者享有相应权利；如原作者要求调整或移除，请联系仓库所有者。请勿将原整合包内容宣称为原创。

## 直接下载

### GitHub（推荐：单文件，一次下载）

[下载 `gears-and-flesh-0.51-beta.mrpack`](https://github.com/kuang24k/gears-and-flesh/releases/download/v0.51-beta/gears-and-flesh-0.51-beta.mrpack)

- 大小：**841,599,521 字节**（约 803 MiB）
- SHA-256：`d51452f1d59b2a154b224b877cf1435765c29edbafc5e6efaa87f9616ed023e9`
- [Release 页面](https://github.com/kuang24k/gears-and-flesh/releases/tag/v0.51-beta)

### Gitee（国内备用：九个分卷，需要先合并）

Gitee 单个 Release 附件不能超过 100 MB，因此把同一个 `.mrpack` 按字节顺序切成了 **9 卷**。请打开 [Gitee Release 页面](https://gitee.com/kyw114514/gears-and-flesh/releases/tag/v0.51-beta)，把下面 9 个文件**全部下载到同一个文件夹**：

```text
gears-and-flesh-0.51-beta.mrpack.001
gears-and-flesh-0.51-beta.mrpack.002
gears-and-flesh-0.51-beta.mrpack.003
gears-and-flesh-0.51-beta.mrpack.004
gears-and-flesh-0.51-beta.mrpack.005
gears-and-flesh-0.51-beta.mrpack.006
gears-and-flesh-0.51-beta.mrpack.007
gears-and-flesh-0.51-beta.mrpack.008
gears-and-flesh-0.51-beta.mrpack.009
```

**不要单独导入 `.001` 这些分卷，也不要对分卷解压。** 请先合并并校验，得到完整的 `gears-and-flesh-0.51-beta.mrpack`。

#### 方法 A：Windows 一键合并校验脚本（推荐）

1. 在本仓库下载 [`tools/merge-gitee-parts.ps1`](https://gitee.com/kyw114514/gears-and-flesh/raw/master/tools/merge-gitee-parts.ps1)，放到 9 个分卷所在的同一文件夹。
2. 在该文件夹打开 PowerShell，执行：

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\merge-gitee-parts.ps1
   ```

3. 脚本会逐卷校验 SHA-256，再按 `001 → 009` 顺序合并为 `gears-and-flesh-0.51-beta.mrpack`，最后再校验完整文件的 SHA-256。任何一卷损坏或缺失都会停止并报错，此时请重新下载对应分卷。

如果系统已有 PowerShell 7，也可以直接用 `pwsh -File .\merge-gitee-parts.ps1`。

#### 方法 B：手工合并

在 9 个分卷所在文件夹打开命令提示符：

```bat
copy /b gears-and-flesh-0.51-beta.mrpack.001+gears-and-flesh-0.51-beta.mrpack.002+gears-and-flesh-0.51-beta.mrpack.003+gears-and-flesh-0.51-beta.mrpack.004+gears-and-flesh-0.51-beta.mrpack.005+gears-and-flesh-0.51-beta.mrpack.006+gears-and-flesh-0.51-beta.mrpack.007+gears-and-flesh-0.51-beta.mrpack.008+gears-and-flesh-0.51-beta.mrpack.009 gears-and-flesh-0.51-beta.mrpack
```

Linux / macOS 可在该目录执行：

```bash
cat gears-and-flesh-0.51-beta.mrpack.00{1..9} > gears-and-flesh-0.51-beta.mrpack
sha256sum gears-and-flesh-0.51-beta.mrpack
```

手工合并不会自动验卷；请确保下载完整。Windows 可用 `certutil -hashfile gears-and-flesh-0.51-beta.mrpack SHA256` 查看完整文件哈希，结果应与上方的 SHA-256 一致。

## 安装与进入游戏

1. 准备好完整整合包 `gears-and-flesh-0.51-beta.mrpack`（不要把后缀改成 `.zip`，也不需要解压）。
2. 使用支持 Modrinth `.mrpack` 格式的 Minecraft 启动器导入，例如较新版本的 PCL2、HMCL 或 Prism Launcher。建议新建独立游戏实例，避免覆盖已有存档和模组。
3. 首次安装需要联网下载 Minecraft、Forge 和整合包索引指向的依赖；请预留足够磁盘空间并等待启动器完成安装。
4. 确认实例为 **Minecraft 1.20.1 + Forge 47.4.10** 后启动游戏。
5. 进入“多人游戏”，客户端已预置服务器入口，选中后点击加入即可，通常不用手动输入地址。若入口显示离线、列表为空或连接超时，可能是服务器关机、入口变更或本地网络问题，请向服主确认最新公网入口。

这个仓库只分发**客户端**，不包含服务端存档、开服程序或 SakuraFrp 隧道密钥。服务器能否连接取决于服主的电脑、网络和隧道是否在线。

## 加入服务器与玩家权限

- 服务器已开启**白名单**并启用强制校验。请先把你的游戏名私下发给服主，由服主确认后才可进入；不在名单内的玩家会被拒绝连接。
- 通过筛选的新玩家默认只有普通权限，没有 OP，不能修改游戏规则或使用管理与作弊命令。
- 已进服的玩家可以输入 `/keepinv`（或 `/keepinv on`）为全服开启死亡不掉落。该设置对全服生效；`/keepinv off` 仅管理员可用，其他游戏规则仍由服主管理。
- 当前使用离线验证，白名单用于筛选玩家，不是账号密码。请勿公开传播入口或冒用他人的游戏名。
- 以上规则全部由服务端控制，客户端整合包无需重新下载或改动。

## 校验值

完整文件（GitHub 单文件，或 Gitee 九卷合并后的文件）必须匹配：

```text
文件名：gears-and-flesh-0.51-beta.mrpack
字节数：841599521
SHA-256：d51452f1d59b2a154b224b877cf1435765c29edbafc5e6efaa87f9616ed023e9
```

各分卷的哈希与仓库根目录的 [`SHA256SUMS`](SHA256SUMS) 一致：

| 分卷后缀 | 字节数 | SHA-256 |
| --- | ---: | --- |
| `.001` | 95,000,000 | `365c52abf213340416c0743fd009b4ee56d037fd2449143504a54e59b73b00d5` |
| `.002` | 95,000,000 | `17f2d18c900b92e98e918781cc46d6c14a2120260e7697548af7de65ba5884b1` |
| `.003` | 95,000,000 | `0696950b8a910936ed77f3cebbf4e67672c6793b39e2a56d8fdac432527d99f0` |
| `.004` | 95,000,000 | `9248d52627fdacd4dab6f51732c6a88fdc31acddd7fdf6d7a5148a4da2426544` |
| `.005` | 95,000,000 | `f4636cd2539253e1f0b8aa81adee1721535291d098352d9c89f8f7962c25f981` |
| `.006` | 95,000,000 | `9489a4222f153266428a3b7e43854000c27f9b1e201870e1e7f5a2ea2efb37ea` |
| `.007` | 95,000,000 | `6ed57ce169d5493aa2a22116f4111810a4e1a7b2a5292f34d7358b06a1dc40e5` |
| `.008` | 95,000,000 | `fe27d9911154829a2a9290b21bc70e3dc09b8f64c64e31005bd7ed2284aea68f` |
| `.009` | 81,599,521 | `e591d22e30cd285467564e1de222468641c696bc38f87f2900f3cdf852414d10` |

九卷大小合计为 841,599,521 字节；重新按顺序拼接后的 SHA-256 与完整文件一致。

## 公开版做了哪些脱敏

公开包由原客户端整理而来，只改动了下列隐私或本机相关文件；整合包索引、模组、任务和其他游戏内容未改动：

| 文件 | 处理 |
| --- | --- |
| `overrides/servers.dat` | 清理旧服务器列表，仅保留公开入口 |
| `overrides/config/authme.json5` | 清空个人账号相关字段 |
| `overrides/config/resourceful-config-web.json` | 清除其中的个人配置/凭据 |
| `overrides/config/touhou_little_maid/sites/llm.json` | 从站点配置的留存副本中移除 API 密钥 |
| `overrides/PCL/config.json` | 清空个人启动器配置 |
| `overrides/PCL/Setup.ini` | 删除写有本机路径的安装脚本 |
| `overrides/mods/check_old.ps1` | 删除旧服务器检查脚本 |

使用的兼容版本、模组和第三方资源仍受各自原许可约束；本仓库不主张拥有这些内容。

## 常见问题

**为什么 Gitee 有九个文件？**  
因为 Gitee 单个 Release 附件不能超过 100 MB，而完整包约 803 MiB。九卷不是九个整合包，必须全部下载后合并成一个 `.mrpack`。

**导入时提示文件损坏、格式错误或大小不对？**  
先确认 Gitee 九卷齐全，并且合并后哈希完全等于 `d51452f1d59b2a154b224b877cf1435765c29edbafc5e6efaa87f9616ed023e9`。哈希不同就重新下载损坏的分卷；GitHub 单文件下载不完整时也请重新下载。

**启动器需要下载东西吗？**  
需要。`.mrpack` 是整合包索引和覆盖文件，启动器首次安装会联网补齐 Minecraft、Forge 和依赖。请使用能正常访问所需下载源的网络。

**能语音吗？**  
服务端目前的 SakuraFrp 入口只转发了游戏 TCP 端口。若整合包使用 Simple Voice Chat 等独立 UDP 语音模组，语音可能不可用；需要服主另行配置 UDP 隧道（默认语音端口 24454）后才能使用。

**服务器一直连不上怎么办？**  
先确认服务器电脑开机、游戏服务端与 SakuraFrp 隧道在线，再确认客户端使用的是服主最新提供的公网入口。不要把服务端密钥、账号令牌或后台地址发到公开场合。

**可以对外宣传这个服务器吗？**  
请先阅读 SakuraFrp 对公开游戏服务器的节点与宣传限制。普通小群熟人联机与公开招人适用的规则不同，公开宣传前应使用允许的“公开游戏”节点并遵守其条款。
