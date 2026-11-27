# LCSC 本地源码开发

本机个人工作台：当前 .env 设有 LCSC_LOCAL_AUTOLOGIN=1，从 http://127.0.0.1:18765/ 或 http://localhost:18765/ 直接进入现有管理员账号。本机能访问此端口的其他用户也会进入该账号。恢复密码登录：设为 0，在本目录执行 `wsl -d Ubuntu24-Dev -- docker compose up -d --no-deps app`；已有会话仍有效，可以退出。若改为局域网监听，此模式自动关闭。

基线：上游 v1.2.0。Windows 编辑此 Git 工作区；Ubuntu24-Dev 的 Docker 运行 Nginx、PHP-FPM、MySQL。仅监听本机 127.0.0.1:18765。

在本目录打开 PowerShell：

```powershell
wsl -d Ubuntu24-Dev -- docker compose up -d --build
wsl -d Ubuntu24-Dev -- docker compose ps
wsl -d Ubuntu24-Dev -- docker compose stop
wsl -d Ubuntu24-Dev -- docker compose start
```

打开 http://127.0.0.1:18765/ 。首次由后端初始化团队版；登录账号和初始密码保存在本机 .env 的 LCSC_ADMIN_USER 和 LCSC_ADMIN_PASS。该文件不纳入 Git，不要分享。

桌面界面在 modules/<模块>/Views 和 Assets，共用界面在 ui，手机端在 mobile。订单导入在 modules/import，库存流水在 modules/stock，BOM 在 modules/bom。源目录以只读方式挂给容器；在 Windows 宿主机编辑后刷新网页即可。PHP 时间戳检查最长约 2 秒，静态资源如有缓存可强制刷新。业务目录按目录挂载。根目录入口按文件挂载：如编辑器替换文件后未刷新，运行 docker compose up -d --force-recreate app web；新增根目录入口需在 override 中为两端补挂载。不要用站内更新改写源码；使用 Git 管理升级。

数据库使用 lcsc-dev_lcsc_db 卷；应用配置、上传和备份等使用 lcsc-dev_lcsc_app 卷。普通 stop/start 和不带 -v 的 down/up 保留数据。不要用 down -v；Git 仓库不是数据库备份。
