{inputs, ...}: let
  inherit (inputs.nixpkgs) lib;
in {
  perSystem = {system, ...}: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) [
          "copilot-language-server"
        ];
    };
  };
}
