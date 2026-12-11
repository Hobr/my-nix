# My NixOS

## 安装

```bash
sudo -i

# 代理 (按需)
export all_proxy=socks5://192.168.1.102:7891

# 拉取配置
nix-shell -p git --run "git clone https://github.com/Hobr/my-nix.git"
cd my-nix

# 核对目标磁盘 ID 是否与 modules/hardware/disko.nix 一致
ls -la /dev/disk/by-id/ | grep nvme

sed -i 's|(import ./_filesystem.nix { inherit uid; })|nixos.disko-btrfs-luks|; s|nixos.boot-secure|nixos.boot-systemd|' modules/hosts/handsonic/default.nix

# disko
nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount \
  --flake .#default

# 恢复 age keyfile
install -d -m 700 /mnt/persist/var/lib/sops-nix
cp /path/to/backup/key.txt /mnt/persist/var/lib/sops-nix/key.txt
chmod 600 /mnt/persist/var/lib/sops-nix/key.txt

# 安装前检查分区挂载与密钥权限
lsblk
findmnt -R /mnt
ls -l /mnt/persist/var/lib/sops-nix/key.txt

# 安装系统
nixos-install \
  --no-root-passwd \
  --option extra-substituters "https://mirrors.cernet.edu.cn/nix-channels/store https://cache.numtide.com https://cache.bingshan.org https://nix-community.cachix.org https://cache.nixos-cuda.org https://nyx-cache.chaotic.cx/" \
  --option extra-trusted-public-keys "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g= cache.bingshan.org-1:HqcG/vJ7jeSLU48jV4yg8Ot+rUPP2v0vIAAnDEqVSvk= nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M= nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk=" \
  --show-trace \
  --root /mnt \
  --flake .#handsonic

# 保留配置仓库到持久化数据目录
mkdir -p /mnt/data/Project
cp -a . /mnt/data/Project/my-nix
chown -R 1000:100 /mnt/data/Project

reboot
```

## 救援

```bash
vgchange -ay system && cryptsetup open /dev/system/root luksroot
nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode mount --flake github:Hobr/my-nix#default
```

## 安装后

### 检查与初始化

先在 Clash Verge 里导入订阅

```fish
# 检查
systemctl --failed
findmnt / /boot /nix /home /persist /data /.swapvol
swapon --show
ls -ld /data

# 虚拟机镜像目录禁用 Btrfs CoW
sudo mkdir -p /var/lib/libvirt/images && sudo chattr +C /var/lib/libvirt/images

# 登录 GitHub CLI
gh auth login
```

### SSH/GPG

```fish
# SSH
ls -l ~/.ssh/id_ed25519
ssh-keygen -lf ~/.ssh/id_ed25519
ssh -T git@github.com

# GPG (Sequoia)
sq key import /run/secrets/gpg_private_key

# 标记完全信任密钥
sq pki link authorize --unconstrained --cert "24A9180E31ABCBE8B8F1CDC3FA76BF63A9A6F0EC" --all

# 验证
sq key list
sq pki link list
```

### 安全启动

```fish
# 1. 恢复 nixos.boot-secure 并写入引导
sed -i 's|nixos.boot-systemd|nixos.boot-secure|' modules/hosts/handsonic/default.nix
make boot
reboot

# 2. 重启时进入 BIOS: 开启 Secure Boot 并切换到 Setup Mode (清除原有密钥)
# 3. 进入系统后 lanzaboote 会自动生成密钥并自动重启, 由 systemd-boot 完成注册

# 4. 再次进入系统后验证状态
sudo sbctl status
sudo bootctl status
```

### TPM

```bash
# 确认 pcrlock 支持且策略文件已生成
/run/current-system/systemd/lib/systemd/systemd-pcrlock is-supported
ls -l /var/lib/systemd/pcrlock.json
sudo systemd-cryptenroll --tpm2-device=list

sudo systemd-cryptenroll \
  --tpm2-device=auto \
  --tpm2-with-pin=true \
  --tpm2-pcrlock=/var/lib/systemd/pcrlock.json \
  --wipe-slot=tpm2 \
  /dev/system/root

# 检查 LUKS 槽位与 TPM2 token
sudo cryptsetup luksDump /dev/system/root

# 清除 TPM2 槽位 (修复用)
sudo systemd-cryptenroll --wipe-slot=tpm2 /dev/system/root
```

### Fwupd

```bash
sudo fwupdmgr refresh --force
sudo fwupdmgr get-updates
sudo fwupdmgr update
```

## SOPS

```bash
# 编辑通用密钥
sops secrets/common.yaml

# 编辑主机专属密钥 (user_password 等)
sops secrets/handsonic.yaml

# 生成用户密码哈希 (用于填入 secrets/handsonic.yaml 的 user_password)
nix-shell -p mkpasswd --run "mkpasswd -m sha-512"

# 生成或更换专用 age keyfile (新机或首次切换):
# 1. 生成密钥文件并妥善备份内容
sudo install -d -m 700 /persist/var/lib/sops-nix
nix-shell -p age --run "age-keygen" | sudo tee /persist/var/lib/sops-nix/key.txt >/dev/null
sudo chmod 600 /persist/var/lib/sops-nix/key.txt
# 2. 导出对应的 age 公钥并更新到 .sops.yaml
sudo cat /persist/var/lib/sops-nix/key.txt | nix-shell -p age --run "age-keygen -y"
# 3. 按新的 .sops.yaml 重新加密密钥文件
sops updatekeys secrets/common.yaml
sops updatekeys secrets/handsonic.yaml
```

新增密钥项步骤:

1. 使用 `sops secrets/common.yaml` 或 `sops secrets/handsonic.yaml` 添加新的键值并保存
2. 在 _modules/core/sops.nix_ 或 _modules/hosts/handsonic/default.nix_ 中声明 `sops.secrets.<name>`
