{self, ...}: {
  flake.nixosModules.glacialConfiguration = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules.glacialHardware
      self.nixosModules.niri
    ];

    boot = {
      loader.systemd-boot.enable = true;
      loader.efi.canTouchEfiVariables = true;
      kernelPackages = pkgs.linuxPackages_latest;
      kernelModules = ["uinput"];
      initrd.kernelModules = ["evdi" "nvidia"];
      extraModulePackages = [config.boot.kernelPackages.evdi config.boot.kernelPackages.nvidia_x11];
    };
    environment.systemPackages = with pkgs; [displaylink htop home-manager wget];
    hardware = {
      bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
      graphics.enable = true;
      graphics.enable32Bit = true;
      nvidia = {
        modesetting.enable = true;
        powerManagement.enable = false;
        open = true;
        prime = {
          offload = {
            enable = true;
            enableOffloadCmd = true;
          };
          amdgpuBusId = "PCI:6:0:0";
          nvidiaBusId = "PCI:1:0:0";
        };
      };
      opentabletdriver.enable = true;
      uinput.enable = true;
    };
    i18n.defaultLocale = "en_US.UTF-8";
    networking.hostName = "glacial";
    networking.networkmanager.enable = true;
    nix.settings.experimental-features = ["nix-command" "flakes"];
    programs = {
      gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
      };
      mtr.enable = true;
      nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = "--keep-since 4d --keep 3";
      };
      steam.enable = true;
      java.enable = true;
    };
    services = {
      gnome.gnome-keyring.enable = true;
      openssh.enable = true;
      xserver = {
        enable = true;
        xkb.layout = "us";
        videoDrivers = ["displaylink" "modesetting" "nvidia"];
      };
      pipewire = {
        enable = true;
        pulse.enable = true;
      };
      libinput.enable = true;
      blueman.enable = true;
      udisks2.enable = true;
      displayManager.sddm = {
        enable = true;
        wayland.enable = true;
      };
      flatpak.enable = true;
    };
    time.timeZone = "America/Mexico_City";
    users.users.marea = {
      isNormalUser = true;
      extraGroups = ["wheel" "networkmanager" "docker"];
      packages = [];
    };

    virtualisation.docker.enable = true;

    nixpkgs.config.allowUnfree = true;
    system.stateVersion = "26.05";
  };
}
