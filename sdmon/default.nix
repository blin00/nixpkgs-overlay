{ lib, stdenv, fetchFromGitHub, glibc ? null }:
stdenv.mkDerivation rec {
  pname = "sdmon";
  version = "8a70aed";

  src = fetchFromGitHub {
    owner = "Ognian";
    repo = "sdmon";
    rev = "${version}";
    hash = "sha256-GG8SebLdAjwX1YU0kbM1oa6rk/KRe8+5mscXWMrM84A=";
  };

  # Upstream links with -static; glibc keeps its static objects (libc.a,
  # libm.a) in a separate output that is not on the linker path by default.
  # musl platforms already ship a static libc, hence the guard.
  nativeBuildInputs =
    lib.optionals (stdenv.hostPlatform.isGnu && glibc != null) [ glibc.static ];

  makeFlags = [
    "-C src"
    "CC=${stdenv.cc.targetPrefix}cc"
    "VERSION_STRING=v${version}"
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 src/sdmon $out/bin/sdmon
    runHook postInstall
  '';

  meta = {
    description = "Reads out the health data of industrial grade SD cards";
    homepage = "https://github.com/Ognian/sdmon";
    license = lib.licenses.gpl2Only;
    mainProgram = "sdmon";
    platforms = lib.platforms.linux;
  };
}
