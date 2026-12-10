{ pkgs, ... }:
{
  programs.mango.enable = true;

  xdg.portal.wlr.settings.screencast = {
    chooser_type = "dmenu";
    chooser_cmd = "${pkgs.wofi}/bin/wofi -d -n";
  };
}
