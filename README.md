# ZWRT-builder · STAR SG350H

从 [fxfall/ZWRT](https://github.com/fxfall/ZWRT) 的 master 或 next 分支构建 ZX279133 固件。仅选择 star_sg350h。

[运行编译](https://github.com/papagaye744/ZWRT-builder/actions/workflows/build.yml) · [下载通过检查的版本](https://github.com/papagaye744/ZWRT-builder/releases)

在 Actions 选择 SG350H → Run workflow，工作流分支保持 main，在 ZWRT source 中默认使用 next，也可手动选择 master。每次取构建时的源码，提交号记录在 sources.txt。若软件包缺失或编译失败，请查看对应步骤日志。失败运行的 artifacts 仅用于诊断。

## 软件与默认设置

- 中文 LuCI，默认猫饭，在系统设置中可改用 Vantage。保留 LuCI 标准管理、路由、防火墙、日志、软件包和网络工具。
- ZTE PON、IPTV、智能 SQM、WireGuard、释放内存和 CPU 调节。CPU 可用频率取决于内核驱动。
- SSR Plus+、OpenClash、Samba、FTP 和 Vlmcsd 默认关闭。代理内核、订阅和账号需按需配置。
- USB 存储、ext4、exFAT、FAT。内置 kmod-mtd-rw，不自动加载，也不写入引导分区。
- 软件选择见 sg350h.config，首次启动设置见 defaults。保留旧配置升级时，请核对原有地址、服务和主题。

## 验证与升级

下载同一版本的镜像和 SHA256SUMS，核对对应文件散列。sysupgrade.bin 用于兼容的 SG350H 系统升级，initramfs.itb 用于内存启动。先备份配置和引导分区，并在设备运行 sysupgrade -T 校验升级镜像。检查失败时停止，不强刷。构建检查不代表已在实机验证光口注册或转发性能。

构建使用上游 LuCI 和软件源，以及 [helloworld](https://github.com/fw876/helloworld)、[猫饭](https://github.com/huladabang/luci-theme-maofan)、[Vantage](https://github.com/anothaDev/luci-theme-vantage)。各组件遵守各自许可。
