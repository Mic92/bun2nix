{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      treefmt = pkgs.treefmt.withConfig {
        runtimeInputs = [
          pkgs.deadnix
          pkgs.elixir
          pkgs.mdformat
          pkgs.nixfmt
          pkgs.prettier
          pkgs.rustfmt
          pkgs.shellcheck
          pkgs.shfmt
          pkgs.statix
          pkgs.toml-sort
          pkgs.zig
        ];
        settings.formatter = {
          deadnix = {
            command = "deadnix";
            options = [ "--edit" ];
            includes = [ "*.nix" ];
          };
          mdformat = {
            command = "mdformat";
            includes = [ "*.md" ];
          };
          mix-format = {
            command = "mix";
            options = [ "format" ];
            includes = [
              "*.ex"
              "*.exs"
            ];
          };
          nixfmt = {
            command = "nixfmt";
            includes = [ "*.nix" ];
          };
          prettier = {
            command = "prettier";
            options = [ "--write" ];
            includes = [
              "*.cjs"
              "*.css"
              "*.html"
              "*.js"
              "*.json"
              "*.json5"
              "*.jsx"
              "*.md"
              "*.mdx"
              "*.mjs"
              "*.scss"
              "*.ts"
              "*.tsx"
              "*.vue"
              "*.yaml"
              "*.yml"
            ];
          };
          rustfmt = {
            command = "rustfmt";
            options = [
              "--config"
              "skip_children=true"
              "--edition"
              "2024"
            ];
            includes = [ "*.rs" ];
          };
          shellcheck = {
            command = "shellcheck";
            includes = [ "*.sh" ];
          };
          shfmt = {
            command = "shfmt";
            options = [
              "-w"
              "-i"
              "2"
              "-s"
            ];
            includes = [ "*.sh" ];
          };
          # statix fix takes a single target
          statix = {
            command = pkgs.runtimeShell;
            options = [
              "-euc"
              ''
                for file in "$@"; do
                  statix fix "$file"
                done
              ''
              "statix-fix"
            ];
            includes = [ "*.nix" ];
          };
          toml-sort = {
            command = "toml-sort";
            options = [ "-i" ];
            includes = [ "*.toml" ];
          };
          zig = {
            command = "zig";
            options = [
              "fmt"
            ];
            includes = [
              "*.zig"
              "*.zon"
            ];
          };
        };
      };
    in
    {
      formatter = treefmt;
      checks.treefmt = treefmt.check self;
    };
}
