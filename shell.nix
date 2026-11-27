{ pkgs ? import <nixpkgs> {} }:

let
  python = pkgs.python313.withPackages (ps: [
    ps.pip
  ]);
in
pkgs.mkShell {
  packages = with pkgs; [
    nodejs
    python
    git
    fish
  ];

  shellHook = ''
    export PYTHONPATH="$PWD/.python-packages''${PYTHONPATH:+:$PYTHONPATH}"

    if [ ! -d .python-packages ]; then
      echo "Installing Python dependencies..."
      pip install --target .python-packages -r requirements.txt
    fi

    exec fish
  '';
}
