{...}: {
  # Provider/model are declarative; Codex OAuth credentials remain runtime-only.
  # Codex OAuth login: CODEX_HOME="$HOME/.local/share/hindsight/codex" codex login
  services.hindsight = {
    enable = true;
    llmProvider = "openai-codex";
    llmModel = "gpt-6-luna";
  };
}
