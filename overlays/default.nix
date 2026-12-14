{inputs}: [
  (final: prev: {
    # Our pinned nixpkgs has tack 1.x, which cannot maintain these v2 pins.
    tack = final.callPackage (inputs.tack-src + "/nix/package.nix") {};
    omp-t3 = final.callPackage ../pkgs/omp-t3.nix {
      src = inputs.omp-t3;
      inherit (inputs._meta.omp-t3) version;
    };
    hindsight = final.callPackage ../pkgs/hindsight {inherit inputs;};
    hindsight-control-plane = final.callPackage ../pkgs/hindsight-control-plane.nix {};

    # Refresh GC roots without touching cache mtimes across terminal panes.
    nix-direnv = prev.nix-direnv.overrideAttrs (old: {
      # Resholve installs this source directly, bypassing its unpacked tree.
      src = old.src.overrideAttrs (unresholved: {
        patches = (unresholved.patches or []) ++ [../pkgs/nix-direnv-refresh-gcroots.patch];
      });
    });

    nockchain = let
      rustToolchain =
        (inputs.fenix.packages.${final.stdenv.hostPlatform.system}.toolchainOf {
          channel = "nightly";
          date = "2026-04-03";
          sha256 = "sha256-WAg39aJqFUa71UYBIAPxIX9uriD11P6uGKAPNmxSNMo=";
        }).withComponents ["cargo" "rustc"];
      rustPlatform = final.makeRustPlatform {
        cargo = rustToolchain;
        rustc = rustToolchain;
      };
    in
      final.callPackage ../pkgs/nockchain.nix {
        src = inputs.nockchain-src;
        revision = inputs._meta.nockchain-src.rev;
        inherit rustPlatform;
      };

    # Drop once nixpkgs-unstable includes NixOS/nixpkgs#528621 (Darwin tests).
    dix = prev.dix.overrideAttrs (old: let
      version = "2.0.1";
      src = final.fetchFromGitHub {
        owner = "manic-systems";
        repo = "dix";
        tag = "v${version}";
        hash = "sha256-KTlFgBEVKJIXymfN2UU8hvGM71PYRcNgJ1XWUmG2AI4=";
      };
    in {
      inherit version src;
      cargoDeps = final.rustPlatform.fetchCargoVendor {
        pname = "dix";
        inherit version src;
        hash = "sha256-pNkSdsxOpv0E/xXs7tMg2vtP0PBU7p8fh3H4IX/u5k4=";
      };
      env = builtins.removeAttrs (old.env or {}) ["TMPDIR"];
      checkFlags = [];
    });
  })
]
