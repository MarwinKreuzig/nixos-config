{ lib, config, inputs, pkgs-libdisplay-info, ... }:
{
  nixpkgs.overlays = [
    # https://github.com/niri-wm/niri/issues/844
    inputs.niri-tearing.overlays.default
    (final: prev: {
      cockatrice =
        ((prev.cockatrice.override { qt5 = final.qt6; }).overrideAttrs
          (finalAttrs: previousAttrs: {
            version = "2026-10-25-Release-3.1.2";
            src = prev.fetchFromGitHub {
              owner = "Cockatrice";
              repo = "Cockatrice";
              rev = finalAttrs.version;
              sha256 = "sha256-yyvdg1PFdNnSGqXW37AebjA6sH3XadCBQI6AvdFwCPQ=";
            };
          }));
    })
  ];


  nixpkgs.config.permittedInsecurePackages = [
  ];

  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn"; # or "ignore"
  };
}
