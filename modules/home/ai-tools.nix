# Coding CLIs and desktop agents.
{ pkgs, ... }:
{
  home.packages = [
    pkgs.cursor-cli
    pkgs.codex
    pkgs.grok-bot
    pkgs.claude-code
  ];
  
  home.file.".codex/AGENTS.md".text = ''
  ## Nix & Missing Tools
  - Never hardcode or search `/nix/store` paths, run `patchelf`, or download prebuilt binaries.
  - Run missing tools with `nix run nixpkgs#<pkg> -- <args>` or `nix shell nixpkgs#<pkg> -c <cmd>`.
  - Prefer `nix develop -c <cmd>` when a `flake.nix` is present.
'';
}