{
  config,
  ...
}:
{
  # CPU微码
  hardware.cpu.intel.updateMicrocode = config.hardware.enableRedistributableFirmware;

  # Intel 温控
  services.thermald.enable = true;

  # 雷电
  services.hardware.bolt.enable = true;

  # 打印机
  services.printing.enable = false;

  # 电源管理
  powerManagement.enable = true;

  environment.persistence."/persist".directories = [
    "/var/lib/boltd"
  ];
}
