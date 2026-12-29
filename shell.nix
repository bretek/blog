let
  sources = import ./npins;
  pkgs = import sources.nixpkgs { };
in
pkgs.mkShell {
  packages = with pkgs; [
    act
    azure-cli
    dart-sass
    glow
    hugo
    opentofu
  ];
}
