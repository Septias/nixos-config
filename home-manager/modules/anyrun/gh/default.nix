{
  lib,
  rustPlatform,
}: let
  cargoToml = lib.importTOML ./Cargo.toml;
in
  rustPlatform.buildRustPackage {
    pname = cargoToml.package.name;
    inherit (cargoToml.package) version;

    src = lib.cleanSource ./.;
    cargoLock = {
      lockFile = ./Cargo.lock;
      allowBuiltinFetchGit = true;
    };

    meta = {
      description = "Anyrun plugin to search your GitHub repositories";
      license = lib.licenses.gpl3;
    };
  }
