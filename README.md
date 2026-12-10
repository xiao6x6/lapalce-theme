# LAPLACE Chat 远程主题（GitHub 托管，推荐）

7 套自定义主题，配合 LAPLACE Chat 的「远程模板」使用。

## 文件

| 文件 | 风格 | 适合 |
|---|---|---|
| theme1.css | 大字描边 | 游戏、杂谈，最不挡画面 |
| theme2.css | 磨砂卡片 | 深色画面、游戏 |
| theme3.css | 霓虹赛博 | 科技风、夜场 |
| theme4.css | 奶油浅色 | 日系、生活区、亮画面 |
| theme5.css | 手账便签 | 可爱风、手账/杂谈，占画面但有个性 |
| theme6.css | 极简白粗字 | 纯白加粗无装饰，画面越暗越好看 |
| theme7.css | 白字黑描边 + 灰底 | 对比强又稳，亮暗画面通用 |

## 部署到 GitHub（约 3 分钟）

1. 打开 <https://github.com/new>
2. 仓库名填 `lapalce-theme`，选 **Public**，不要勾 README
3. 建好后点 **uploading an existing file**
4. 把本文件夹里的 4 个 `.css` 和 `README.md` 拖进去，点 **Commit changes**
5. 用下面这个地址（推荐 jsDelivr，它会返回正确的 `text/css`）：

   ```
   https://cdn.jsdelivr.net/gh/你的用户名/lapalce-theme@main/theme1.css
   ```

   备用（GitHub raw）：

   ```
   https://raw.githubusercontent.com/你的用户名/lapalce-theme/main/theme1.css
   ```

6. 把链接填进 LAPLACE Chat 的「远程模板」

> 换主题只改文件名：`theme1.css` → `theme2.css`，链接其他不变。

## 验证清单

- [ ] 浏览器打开链接，直接显示纯 CSS 文本（不是 404、不是下载）
- [ ] F12 → Network，`content-type` 是 `text/css`
- [ ] 响应头带 `access-control-allow-origin: *`
- [ ] 无痕窗口（未登录）也能打开

## 国内访问优化

`cdn.jsdelivr.net` 偶尔抽风，可换镜像域名，路径完全一样：

- `https://fastly.jsdelivr.net/gh/...`
- `https://gcore.jsdelivr.net/gh/...`

`raw.githubusercontent.com` 国内经常打不开，所以优先 jsDelivr。

## 常见问题

| 现象 | 原因 | 处理 |
|---|---|---|
| jsDelivr 404 | 新仓库缓存还没生成 | 等 1~2 分钟；或把 `@main` 换成具体 commit hash |
| raw 打不开 | 国内网络 | 换 jsDelivr |
| 403 / HTML | 仓库私有，或链接错 | 确认仓库是 Public |
| 改了不生效 | CDN 缓存 | URL 后加 `?v=2` |
| 加载了但样式没变 | 选择器不匹配 / `@layer` 兼容 | 去掉 `@layer template { }` 外壳再试 |
| OBS 里没变化 | OBS 源 URL 没带主题参数 | 检查 OBS 源的 URL 并刷新源 |

## 备选：Gitee

如果 GitHub 不方便，也可以用 Gitee 公开仓库的 raw 链接：

```
https://gitee.com/用户名/仓库/raw/master/theme1.css
```

注意 Gitee raw 可能有防盗链（403）、Content-Type 为 `text/plain`、无 CORS 头，稳定性不如 GitHub + jsDelivr。

## 脚本

- `push-github.bat`：本机已装 git 时，双击后粘贴仓库地址即可推送（GitHub 需要 Personal Access Token 作为密码）
- `push-gitee.bat`：同上，用于 Gitee
