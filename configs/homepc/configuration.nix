{
  config,
  lib,
  pkgs,
  hyprland,
  solidcraft,
  ...
}:
# let
#   pkgs-unstable = hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
# in
{
  imports = [
    ./hardware-configuration.nix
    ./ssh-secrets.nix
    # ./proton-wireguard.nix
    # ./mullvad-wireguard.nix
    ./virt.nix
    ./sanoid.nix
    ./zsh.nix
    ./llama-cpp.nix
    ../shared/by-all
    ../shared/by-pcs
  ];

  nix.settings.system-features = [
    "gccarch-znver4"
    "benchmark"
    "big-parallel"
    "kvm"
    "nixos-test"
  ];

  networking = {
    hostName = "homepc";
    hostId = "dae119c6";
    nameservers = [ "192.168.1.112" ];
  };

  # security.pki.certificateFiles = [/home/nikola/.local/share/mkcert/rootCA.pem];

  hardware = {
    enableRedistributableFirmware = lib.mkDefault true;
    graphics = {
      # package = pkgs-unstable.mesa;
      package = pkgs.mesa;
      enable32Bit = true;
      # package32 = pkgs-unstable.pkgsi686Linux.mesa;
      package32 = pkgs.pkgsi686Linux.mesa;
    };

    i2c.enable = true;
  };

  services = {
    envfs.enable = true;
    flatpak.enable = true;
  };

  environment = {
    systemPackages = with pkgs; [
      amdgpu_top
      fladder
      lact
      fuse-overlayfs
      psmisc
      solidcraft.packages.${pkgs.stdenv.hostPlatform.system}.default
      proton-vpn
      opencode
      nono
      zoom-us
    ];
  };

  system.stateVersion = "24.05"; # Did you read the comment?
}
