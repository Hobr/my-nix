{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.nvidia =
    { pkgs, ... }:
    {
      # OpenGL
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          libva-vdpau-driver
          libvdpau-va-gl
          nvidia-vaapi-driver
        ];
      };

      environment.systemPackages =
        with pkgs;
        [
          libva
          mesa
          virtualgl

          nvtop

          # CUDA
          cudatoolkit
          cudaPackages.cudnn
        ]
        ++ (with pkgs.vulkanPackages_latest; [
          vulkan-extension-layer
          vulkan-loader
          vulkan-tools
          vulkan-validation-layers
        ]);

      # NVIDIA驱动
      services.xserver.videoDrivers = [ "nvidia" ];
      hardware.nvidia = {
        package = pkgs.nvidia_cachyos-bore;
        open = true;
        modesetting.enable = true;
        powerManagement.enable = true;
        dynamicBoost.enable = true;
        powerManagement.finegrained = false;
        nvidiaSettings = false;
      };

      hardware.nvidia-container-toolkit = {
        enable = true;
        mount-nvidia-executables = true;
        mount-nvidia-docker-1-directories = true;
      };

      nixpkgs.config.cudaSupport = true;

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.nvidia ];
    };

  flake.modules.homeManager.nvidia = {
    xdg.configFile."uwsm/env-hyprland".text = ''
      # NVIDIA
      export __GLX_VENDOR_LIBRARY_NAME=nvidia
      export LIBVA_DRIVER_NAME=nvidia
      export NVD_BACKEND=direct
      export ELECTRON_OZONE_PLATFORM_HINT=auto
    '';
  };
}
