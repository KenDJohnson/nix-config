{
  imports = [./personal.nix];
  devTools.latex = true;
  networkingTools = true;
  # The mini's HTTPS API is reachable only within the Tailscale network.
  agents.omp.hindsight.apiUrl = "https://kens-mac-mini.thrush-mimosa.ts.net:8443";
}
