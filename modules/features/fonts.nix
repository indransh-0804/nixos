{
  flake.modules.nixos.font =
    { pkgs, ... }:
    {
      fonts = {
        packages = with pkgs; [
          # UI
          inter
          noto-fonts-color-emoji

          # Nerd Fonts
          nerd-fonts.symbols-only

          # Monospace
          maple-mono.truetype
          fira-code
        ];

        enableDefaultPackages = false;

        fontconfig = {
          enable = true;
          defaultFonts = {
            serif = [ "Inter" ];
            sansSerif = [ ];
            monospace = [
              "Maple Mono"
              "Fira Code"
            ];
            emoji = [ " Noto Color Emoji" ];
          };
          antialias = true;
          hinting = {
            enable = true;
            style = "slight";
            autohint = false;
          };
          subpixel = {
            rgba = "rgb";
            lcdfilter = "default";
          };
        };
      };
    };
}
