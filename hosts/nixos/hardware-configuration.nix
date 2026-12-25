{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  imports = [(modulesPath + "/installer/scan/not-detected.nix")];

  boot = {
    initrd = {
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "usb_storage"
        "usbhid"
        "sd_mod"
      ];
      kernelModules = ["amdgpu"];
      # verbose = false;
      # systemd.enable = true;
    };
    kernelModules = ["kvm-amd"];
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "systemd.show_status=auto"
      "rd.udev.log_level=3"
    ];
    extraModulePackages = [];
    loader = {
      systemd-boot.enable = true;
      systemd-boot.consoleMode = "max";
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
    plymouth = {
      enable = true;
      theme = "breeze";
      # tpm2-totp.enable = true;
      logo = "${pkgs.nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake-white.png";
      extraConfig = "DeviceScale=1";
    };
  };

  # BOOT
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/46D6-82C2";
    fsType = "vfat";
    options = ["umask=0077"];
  };
  boot.initrd.luks.devices = {
    "CRYPTROOT".device = "/dev/disk/by-uuid/bcb8418a-7831-46a0-ab20-074111ea6add";
    "CRYPTDATA".device = "/dev/disk/by-uuid/983f4c2c-e993-46a6-be0a-e698b26111a7";
  };

  # ROOT disk
  fileSystems = {
    "/" = {
      device = "/dev/mapper/CRYPTROOT";
      fsType = "btrfs";
      options = [
        "subvol=@root"
        "compress=zstd"
        "noatime"
      ];
    };
    "/nix" = {
      device = "/dev/mapper/CRYPTROOT";
      fsType = "btrfs";
      options = [
        "subvol=@nix"
        "compress=zstd"
        "noatime"
      ];
    };
    "/persist" = {
      device = "/dev/mapper/CRYPTROOT";
      fsType = "btrfs";
      options = [
        "subvol=@persist"
        "compress=zstd"
        "noatime"
      ];
    };
    "/var/log" = {
      device = "/dev/mapper/CRYPTROOT";
      fsType = "btrfs";
      options = [
        "subvol=@log"
        "compress=zstd"
        "noatime"
      ];
      neededForBoot = true;
    };
    "/vm" = {
      device = "/dev/mapper/CRYPTROOT";
      fsType = "btrfs";
      options = [
        "subvol=@vm"
        "compress=zstd"
        "noatime"
      ];
    };
  };

  # HOME disk
  fileSystems = {
    "/home/hollowillow" = {
      device = "/dev/mapper/CRYPTDATA";
      fsType = "btrfs";
      options = [
        "subvol=@home"
        "compress=zstd"
        "noatime"
        "users"
        "exec"
      ];
    };
    "/home/hollowillow/media" = {
      device = "/dev/mapper/CRYPTDATA";
      fsType = "btrfs";
      options = [
        "subvol=@media"
        "compress=zstd"
        "noatime"
        "users"
        "exec"
      ];
    };
    "/home/hollowillow/.local/share/Steam/steamapps/common" = {
      device = "/dev/mapper/CRYPTDATA";
      fsType = "btrfs";
      options = [
        "subvol=@steam"
        "compress=zstd"
        "noatime"
        "users"
        "exec"
      ];
    };
  };

  # SWAP
  fileSystems."/swap" = {
    device = "/dev/mapper/CRYPTROOT";
    fsType = "btrfs";
    options = ["subvol=@swap"];
  };
  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 4 * 1024;
    }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
