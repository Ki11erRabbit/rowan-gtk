{ pkgs ? import <nixpkgs> {} }:
let rowan-source = pkgs.fetchFromGitHub {
    owner = "Ki11erRabbit";
    repo = "rowan";
    rev = "main";
    hash = "sha256-knlbqJLA1WszLGWo9TPAO1eb4a2zK2abCYDKAFsOvEE=";
    };
    rowan = (pkgs.callPackage "${rowan-source}/rowan.nix" {});
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    rustc
    cargo
    libunwind
    pkg-config
    rowan.rowan-runtime
    ncurses
  ];

  
    shellHook = ''
      export LD_LIBRARY_PATH=${pkgs.libunwind}/lib:$LD_LIBRARY_PATH
    '';
}
