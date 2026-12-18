{ pkgs, ... }: {

  imports = [
    ./hyprland
    ./kdeconnect.nix
    ./mpv
  ];

  programs = {
    obs-studio.enable = true;
    opencode = {
      enable = true;
      package = null;
      settings = {
        provider = {
          "llama-local" = {
            name = "Llama.cpp (GPU)";
            npm = "@ai-sdk/openai-compatible";
            options = {
              baseURL = "http://localhost:8080/v1";
            };
            models = {
              "qwen4-think" = {
                name = "Qwen4-35B-A3B (Thinking)";
              };
              "qwen4-fast" = {
                name = "Qwen4-35B-A3B (Non-Thinking)";
              };
            };
          };

          "radiance-local" = {
            name = "Radiance (GPU)";
            npm = "@ai-sdk/openai-compatible";
            options = {
              baseURL = "http://localhost:8000/v1";
              apiKey = "{file:/home/nikola/.config/radiance/api-key}";
            };
            models = {
              "qwen4-radiance-think" = {
                id = "qwen4-radiance";
                name = "Qwen4-35B-A3B Radiance (Thinking)";
                limit = { context = 262144; output = 32768; };
              };
              "qwen4-radiance-fast" = {
                id = "qwen4-radiance";
                name = "Qwen4-35B-A3B Radiance (Non-Thinking)";
                limit = { context = 262144; output = 32768; };
                options = { reasoningEffort = "none"; };
              };
            };
          };
        };
      };
    };
  };

}
