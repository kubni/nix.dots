{
  programs.starship = {
    enable = true;

    settings = {
      add_newline = true;
      format = ''
         (bold fg:81a1c1)in $directory$git_branch ''${custom.ssh}
        [└─>](bold fg:81a1c1) $character
      '';

      character = {
        success_symbol = "[λ](bold fg:#81a1c1)";
        error_symbol = "[λ](bold fg:#bf616a)";
      };

      custom.ssh = {
        description = "Marker for remote logins";
        when = true;
        command = ''if [ -n "$SSH_CONNECTION" ] || [ -n "$SSH_TTY" ]; then echo "[$(uname -n)]"; fi'';
        format = "[$output]($style) ";
        style = "bold fg:#a3be8c";
      };

      directory = {
      	truncation_length = 1;
      };
    };
  };
}
