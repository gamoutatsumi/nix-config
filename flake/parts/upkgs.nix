{
  system,
  inputs,
}:
(import inputs.nixpkgs-unstable {
  inherit system;
  config = {
    allowUnfree = true;
  };
  overlays = [
    # keep-sorted start
    inputs.agenix-rekey.overlays.default
    inputs.agenix.overlays.default
    inputs.deno-overlay.overlays.deno-overlay
    inputs.emacs-overlay.overlays.default
    inputs.neovim-nightly-overlay.overlays.default
    inputs.nix-vscode-extensions.overlays.default
    inputs.vim-overlay.overlays.default
    # keep-sorted end
    (_: prev: { deno = prev.deno."2.8.3"; })
  ];
})
