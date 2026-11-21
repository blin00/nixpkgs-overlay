{ lib, stdenv, fetchFromGitHub, glibc ? null }:
stdenv.mkDerivation rec {
  pname = "sdmon";
  version = "0.9.0";

  src = fetchFromGitHub {
    owner = "Ognian";
    repo = "sdmon";
    rev = "v${version}";
    hash = "sha256-2I0fFHxhvO5jbMorOUOQl5jw9s/53s+tYNrer00FFhk=";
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
