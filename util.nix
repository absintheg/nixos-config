# Module to allow conditional imports
# by manually importing them

{ lib }:
rec {
  importModuleConfig =
    module: args:
    let
      moduleAttrs = import module args;
      moduleConfig = builtins.removeAttrs moduleAttrs [ "imports" ];
      hasImports = builtins.hasAttr "imports" moduleAttrs;
      importsConfig =
        if hasImports then
          (map (importedModule: importModuleConfig importedModule args) moduleAttrs.imports)
        else
          [ ];
    in
    lib.mkMerge (
      [
        moduleConfig
      ]
      ++ importsConfig
    );

  mkConditionalModule =
    module: condition:
    (
      { pkgs, ... }@args:
      {
        config = lib.mkIf condition (importModuleConfig module args);
      }
    );
}
