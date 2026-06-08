{ pkgs, lib, config, inputs, ... }:

{
  # https://devenv.sh/basics/
  env.GREET = "devenv";

  # https://devenv.sh/packages/
  packages = [ pkgs.git ];

  # https://devenv.sh/languages/
  languages.go.enable = true;
  languages.go.delve.enable = true;
  languages.go.lsp.enable = true;

  # https://devenv.sh/scripts/
  scripts.hello.exec = ''
    echo Hello, $USER!
  '';

  # https://devenv.sh/basics/
  enterShell = ''
    hello
    git --version
  '';

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';
}
