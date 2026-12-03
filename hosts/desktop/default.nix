{config, ...}: {
  imports = [./hardware-configuration.nix];

  networking.hostName = "nixos-desktop";

  services.xserver.videoDrivers = ["nvidia"];
  boot.initrd.kernelModules = ["nvidia"];

  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.beta;
  };
}
