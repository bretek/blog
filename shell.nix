let
  sources = import ./npins;
  pkgs = import sources.nixpkgs { };
  opentofu = pkgs.opentofu.withPlugins (p: [
    p.hashicorp_azurerm
  ]);
in
pkgs.mkShell {
  packages =
    with pkgs;
    [
      act
      azure-cli
      dart-sass
      glow
      hugo
    ]
    ++ [ opentofu ];
}
