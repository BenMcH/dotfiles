{ config, lib, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    extraConfig = ''
      IgnoreUnknown UseKeychain
      AddKeysToAgent yes
      UseKeychain yes
      ForwardAgent yes

      ${lib.optionalString pkgs.stdenv.hostPlatform.isDarwin "Include ${config.home.homeDirectory}/.colima/ssh_config"}
      Include configs/*
    '';

    settings = {
      "pi" = {
        HostName = "192.168.86.43";
        User = "ubuntu";
      };
      "hermes" = {
        HostName = "192.168.86.49";
        User = "mchone";
      };
      "appvm" = {
        HostName = "192.168.86.8";
        User = "mchone";
      };

      "*" = lib.hm.dag.entryAfter [ "pi" "hermes" "appvm" ] {
        SetEnv.TERM = "xterm-256color";
      };
    };
  };
}
