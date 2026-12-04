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
    rev = "a94af2cdafed8975781ff1c044b5f46e24c17c69";
    hash = "sha256-NJuXfofCJnb5j0PEzU4bc7tOz6T70wLnZ6TF0Q8eLXE=";
  };

  cargoHash = "sha256-YKg9Oq4Y+CpN/gXEhdmYBw/IAFPOH3jESyAPS9b2vTE=";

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
