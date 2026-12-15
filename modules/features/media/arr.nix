{
  flake.modules.nixos.media = { config, ... }: {
    nixflix = {
      prowlarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."prowlarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."prowlarr/password".path;
          indexers = [
            { name = "Knaben"; }
            { name = "The Pirate Bay"; }
            { name = "Nyaa.si"; }
            { name = "Free JAV Torrent"; }
          ];
        };
      };
      sonarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."sonarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."sonarr/password".path;
        };
      };

      radarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."radarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."radarr/password".path;
        };
      };
      lidarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."radarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."radarr/password".path;
        };
      };
    };
    sops.secrets = {
      "sonarr/api_key" = { };
      "sonarr/password" = { };
      "radarr/api_key" = { };
      "radarr/password" = { };
      "prowlarr/api_key" = { };
      "prowlarr/password" = { };
      "lidarr/api_key" = { };
      "lidarr/password" = { };
    };
  };
}
