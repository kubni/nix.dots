{ ... }:

{
  programs.zsh = {
    shellAliases = {
      nightlight = "wlsunset -l 44.8 -L 20.4";
      ocn = "nono run --profile nolabs-ai/opencode -- opencode --standalone";
    };

    interactiveShellInit = ''
      wcp() {
        wl-copy < "$1"
      }
    '';
  };
}
