# System configurations

`hosts/default.nix` names three Darwin systems and the standalone `dev-vm` home. Each host directory declares its identity and selects modules. Put machine flags and toolchain selections in `sharedModules`: Darwin and Home Manager evaluate the same list. Put launchd jobs, macOS settings and other system-only definitions in `systemModules`.

## Build and switch

From the checkout, using Nix with `nix-command`, `flakes` and `pipe-operators` enabled:

```sh
nh darwin build . --hostname Kens-MBP
nh darwin switch . --hostname Kens-MBP
nh home switch . -c dev-vm       # on the x86_64-linux VM
```

The other Darwin names are `Kens-Mac-mini` and `Kens-MacBook-Pro` (work). The flake is just an adapter that passes the checkout revision to Darwin; the existing `nixswitch mini` deployment still uses it. To bypass flakes entirely:

```sh
nix build -f . darwinConfigurations.Kens-MBP.system
nix eval -f . homeConfigurations.dev-vm.activationPackage.drvPath --raw
```

The desktop role installs `omp-t3` for T3 Code. Under **Settings → Providers → Pi**, set **Binary Path** to the output of `command -v omp-t3` and leave **Arguments** blank. The shim uses your existing `omp`; if the GUI cannot find it, set `OMP_PATH` in the provider environment. Automatic filing of public GitHub issues is off unless you set `OMPT3_ISSUES=1`.

## Update dependencies

Builds read the committed [tack](https://docs.manic.systems/tack/) locks; the CLI is needed only to maintain them. The configuration installs tack 2.0.0. Before switching, enter `nix shell github:manic-systems/tack/393ed432b3321a44a87e8a588552b51d5dad8f6e` for the same CLI. Run updates as your user in a writable checkout, then build and review the lock diff before deploying.

```sh
tack look
tack update system             # nixpkgs, nix-darwin, Home Manager, Determinate
tack update python
tack update agents             # omp, omp-t3 and herdr
tack update omp                # one pin
```

The root `.tack/` contains only public dependencies. Neither evaluating the work laptop nor updating this set requires personal SSH access. The personal Macs opt into `pins/personal/.tack/`. Its only pin, `agentd`, keeps its own upstream dependency graph and is frozen: a normal update skips it, even inside that directory. To **deliberately** advance it, run from the repo root:

```sh
TACK_DIR=pins/personal/.tack tack update agentd
nix eval --raw .#darwinConfigurations.Kens-Mac-mini.config.services.agentd.snapPackage.outPath
```

Compare that path before and after an agentd update: a changed helper can invalidate its macOS Full Disk Access grant. Commit the personal lock and updated freeze together. Never copy private keys into either pin set.

Keep follows scoped to individual pins; `tack dedup` can suggest broader rules, but applying them can change upstream derivations. The dix and nix-direnv fixes remain package overlays, so fresh hosts do not need `tack materialize`. To upgrade tack itself, change the `tack-src` release, explicitly update that pin, and run `tack init --resolver` with the new CLI for **both** pin directories.
