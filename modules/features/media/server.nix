{
  flake.modules.nixos.media = { config, ... }: {
    nixflix = {
      jellyfin = {
        enable = true;
        openFirewall = true;
        apiKey._secret = config.sops.secrets."jellyfin/api_key".path;
        users.admin = {
          mutable = false;
          policy.isAdministrator = true;
          password._secret = config.sops.secrets."jellyfin/password".path;
        };
        system = {
          metadataPath = "${config.nixflix.stateDir}/jellyfin/metadata";
          # plugins
          pluginRepositories = {
            "Intro Skipper" = {
              url = "https://intro-skipper.org/manifest.json";
              hash = "sha256-HN98+B42liMsX1YlX7Ys+ivG7c8esUiMbbxrT+DnACQ=";
              enabled = true;
            };
          };
        };
      };

      seerr = {
        enable = true;
        apiKey._secret = config.sops.secrets."seerr/api_key".path;
      };

    };
    systemd.tmpfiles.settings."20-jellyfin-metadata"."${config.nixflix.stateDir}/jellyfin/metadata".d =
      {
        user = config.nixflix.jellyfin.user;
        group = config.nixflix.jellyfin.group;
        mode = "0755";
      };
    sops.secrets = {

      "jellyfin/api_key" = { };
      "jellyfin/password" = { };
      "seerr/api_key" = { };
      "navidrome/password" = { };
    };
  };
}
