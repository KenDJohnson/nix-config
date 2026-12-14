{
  lib,
  stdenvNoCC,
  makeWrapper,
  nodejs_24,
  versionCheckHook,
  src,
  version,
}:
stdenvNoCC.mkDerivation {
  pname = "omp-t3";
  inherit src version;

  # The shim uses only Node builtins. Keep its package-relative layout.
  nativeBuildInputs = [makeWrapper];
  buildInputs = [nodejs_24];
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/lib/omp-t3" "$out/bin"
    cp -R bin src assets package.json README.md "$out/lib/omp-t3/"
    # Public issue filing uses the caller's gh credentials; make it opt-in.
    makeWrapper "$out/lib/omp-t3/bin/omp-t3" "$out/bin/omp-t3" \
      --set-default OMPT3_ISSUES 0
    runHook postInstall
  '';
  nativeInstallCheckInputs = [versionCheckHook];
  doInstallCheck = true;

  meta = {
    description = "Run Oh My Pi as a T3 Code Pi provider";
    homepage = "https://github.com/hashangit/omp-t3";
    license = lib.licenses.mit;
    mainProgram = "omp-t3";
    inherit (nodejs_24.meta) platforms;
  };
}
