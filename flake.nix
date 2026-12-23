{
  description = "STM32L476RG ThreadX development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # Compiler and linker
          llvmPackages_18.clang-unwrapped
          llvmPackages_18.llvm
          llvmPackages_18.lld

          # ARM GNU toolchain and runtime libraries
          gcc-arm-embedded

          # Build tools
          cmake
          gnumake

          # Hardware programming and debugging
          openocd
          gdb
          stlink

          # Version control
          git
        ];

        shellHook = ''
          echo "STM32L476RG development environment loaded"
        '';
      };
    };
}