{ stdenv, fetchFromGitHub, autoreconfHook, tcl, tclPackages }:

stdenv.mkDerivation rec {
  pname = "tcllauncher";
  version = "1.11";

  src = fetchFromGitHub {
    owner = "flightaware";
    repo = "tcllauncher";
    rev = "v${version}";
    hash = "sha256-veNMMVxyTexK550xUdZefxHHl276TupJoflVgY/AFKI=";
  };

  nativeBuildInputs = [ autoreconfHook ];

  buildInputs = [ tcl tcl.tclPackageHook tclPackages.tclx ];

  configureFlags = [
    "--with-tcl=${tcl}/lib"
    "--exec_prefix=$(out)"
  ];
}
