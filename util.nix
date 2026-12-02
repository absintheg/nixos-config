{ lib }:
rec {
  importModuleConfig =
    module: args:
    let
      moduleAttrs = import module args;
      importsConfig = map (importedModule: importModuleConfig importedModule) moduleAttrs.imports;
    in
    lib.mkMerge (
      [
        moduleAttrs.config
      ]
      ++ importsConfig
    );

  mkConditionalModule =
    module: condition:
    { ... }@args:
    {
      config = lib.mkIf condition (importModuleConfig module) args;
    };
}
