{
  # Elysium Rocky Linux 9 System Inventory Flake
  #
  # This flake provides a development environment for Rocky Linux 9 with Python 3.9.21,
  # specifically configured for system inventory operations
  #
  # ## Description
  #
  # The flake description serves as the primary identifier for this Nix flake,
  # indicating it's an Elysium-branded Rocky Linux 9 environment with a specific
  # Python version (3.9.21) pre-configured.
  #
  # ## Usage
  #
  # This description will be displayed when listing flakes or running `nix flake metadata`.
  description = "Elysium Rocky Linux 9 with Python 3.9.21";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };

        python = pkgs.python39;
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            python
            pkgs.python39Packages.pip
            pkgs.python39Packages.virtualenv
          ];

          shellHook = ''
            echo "Using Python: $(which python)"
            python --version
          '';
        };
      });
}