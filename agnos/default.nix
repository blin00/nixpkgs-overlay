{
  fetchFromGitHub,
  lib,
  nixosTests,
  rustPlatform,
  openssl,
  pkg-config,
}:
rustPlatform.buildRustPackage rec {
  pname = "agnos";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "blin00";
    repo = "agnos";
    rev = "fcd7e1e4b8eee55a3d8ea0b5682ba70313116125";
    hash = "sha256-P/nrv/67EbvWwnoMDTT3BDTzh/GDA70eS8W45W5Yj0A=";
  };

  cargoHash = "sha256-ed3DTkKEbmAbjYrtWqI9C4DToED4OUEgnEmRiw/DdVM=";

  buildInputs = [ openssl ];
  nativeBuildInputs = [ pkg-config ];

  meta = {
    description = "Obtains certificates from Let's Encrypt using DNS-01 without the need for API access to the DNS provider";
    homepage = "https://github.com/krtab/agnos";
    license = lib.licenses.mit;
    # maintainers = with lib.maintainers; [ justinas ];
  };

  passthru.tests = nixosTests.agnos;
}
