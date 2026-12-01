{
  description = "Personal tools";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.buildEnv {
        name = "my-tools";

        paths = with pkgs; [
          ansible
          bat
          chezmoi
          difftastic
          eza
          fzf
          gh
          git  # Config-based Git hooks require Git 2.54 or later.
          hyperfine
          jujutsu
          melody
          mise
          nodejs
          pnpm
          ruff
          sshpass
          tmux
          uv
          wget
        ];
      };
    };
}
