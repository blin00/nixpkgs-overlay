self: super:

with super;

{
  agnos = callPackage (import ./agnos) {};
  chrony-nts-pool = callPackage (import ./chrony-nts-pool) {};
  chrony-wait = callPackage (import ./chrony-wait) {};
  cpuminer-opt = callPackage (import ./cpuminer-opt) {};
  dump1090-fa = callPackage (import ./dump1090-fa) {};
  electrumx = callPackage (import ./electrumx) {};
  fake-hwclock = callPackage (import ./fake-hwclock) {};
  fr24feed = callPackage (import ./fr24feed) {};
  garlicoind = callPackage (import ./garlicoind) {};
  gratttool = callPackage (import ./gratttool) {};
  install-safe = callPackage (import ./install-safe) {};
  mlat-client = callPackage (import ./mlat-client) {};
  mlucas = callPackage (import ./mlucas) {};
  piaware = callPackage (import ./piaware) {};
  sdmon = callPackage (import ./sdmon) {};
  tcllauncher = callPackage (import ./tcllauncher) {};
  tor-monitor = callPackage (import ./tor-monitor) {};
  yopass = callPackage (import ./yopass) {};

  aws-lc-me = super.aws-lc.overrideAttrs (finalAttrs: previousAttrs: {
    version = "5.12.0";
    src = fetchFromGitHub {
      owner = "aws";
      repo = "aws-lc";
      rev = "v${finalAttrs.version}";
      hash = "sha256-O+0UG6Zk6U9b73B9qDSZ9aC32WL1anJIgH0TRgVpONI=";
    };
    postInstall = ''
      moveToOutput lib/crypto/cmake "$dev"
      moveToOutput lib/ssl/cmake "$dev"
    '';
  });

  meshtastic = super.meshtastic.overridePythonAttrs (finalAttrs: previousAttrs: {
    version = "2.7.11";
    src = fetchFromGitHub {
      owner = "meshtastic";
      repo = "python";
      tag = finalAttrs.version;
      hash = "sha256-jHtGbG5W4KoX4pYr9WfrY56tlr2nhvhM0DeDddMOvis=";
    };
  });

  # do not use to run a relay (weird connection drops)
  tor-awslc = (tor.override {
    openssl = self.aws-lc;
  }).overrideAttrs (previousAttrs: {
    patches = (previousAttrs.patches or []) ++ [ ./tor-awslc.patch ];
  });
}
