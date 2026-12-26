{ config, lib, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      switch = "sudo nixos-rebuild switch --flake .#${config.networking.hostName}";
      ls = "lsd";
      df = "duf";
      dcud = "docker compose up -d";
    };

    interactiveShellInit = ''
      source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      eval "$(fzf --zsh)"

      dclf() {
        docker compose logs -f "$1"
      }
    '';
  };

  # environment.systemPackages = [ pkgs.zsh pkgs.zsh-fzf-tab ];
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
}
