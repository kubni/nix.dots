{ config, pkgs, lib, ... }:
{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;
    settings = {
      host = "127.0.0.1";
      port = 8080;
      models-preset = "/etc/llama-cpp/models.ini";
      models-max = 1;
      api-key-file = "%d/api-key";
    };
  };

  # Restart the server whenever the preset changes
  systemd.services.llama-cpp = {
    restartTriggers = [ config.environment.etc."llama-cpp/models.ini".source ];
    wantedBy = lib.mkForce [ ]; # Stop it from starting at boot
    environment.XDG_CACHE_HOME = "/var/cache/llama-cpp";
    serviceConfig.LoadCredential = [ "api-key:/etc/llama-cpp/api-key" ];
  };

  environment.etc."llama-cpp/models.ini".text = ''
    version = 1

    [*]
    fa = on
    jinja = true
    np = 1
    c = 65536
    b = 4096
    ub = 2048
    fit-target = 2048
    cache-ram = 2048
    sleep-idle-seconds = 600
    load-mode = none
    lazy-mode = off

    [qwen4-think]
    model = /var/lib/llama-models/qwen4/UD-IQ4_XS/Qwen4-35B-A3B-UD-IQ4_XS-00001-of-00002.gguf
    ctk = q8_0
    ctv = q8_0
    t = 6
    spec-type = draft-mtp
    spec-draft-n-max = 2
    sleep-idle-seconds = -1
    temp = 1.0
    top-p = 0.95
    top-k = 20
    min-p = 0.0
    reasoning-budget = 6000
    reasoning-preserve = false

    [qwen4-fast]
    model = /var/lib/llama-models/qwen4/UD-IQ4_XS/Qwen4-35B-A3B-UD-IQ4_XS-00001-of-00002.gguf
    ctk = q8_0
    ctv = q8_0
    t = 6
    spec-type = draft-mtp
    spec-draft-n-max = 2
    sleep-idle-seconds = -1
    reasoning = off
    temp = 0.7
    top-p = 0.8
    top-k = 20
    min-p = 0.0
    presence-penalty = 1.5



  '';
}
