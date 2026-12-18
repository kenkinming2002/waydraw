{
  description = "Waydraw";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs }: rec {
    overlay = final: prev: {
      inherit (packages.${prev.stdenv.hostPlatform.system}) waydraw;
    };

    packages = builtins.mapAttrs (system: pkgs: with pkgs; {
      default = self.packages.${system}.waydraw;
      waydraw = stdenv.mkDerivation {
        name = "waydraw";
        src = self;
        nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
        buildInputs = [ wayland libxkbcommon cairo ];
      };
    }) nixpkgs.legacyPackages;
  };
}
