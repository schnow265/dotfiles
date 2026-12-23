{
  lib,
  stdenv,
  autoPatchelfHook,
  installShellFiles,
  inputs,
}:

let
  pins = {
    x86_64-linux = "mise-linux-x64";
    aarch64-darwin = "mise-macos-arm64";
    aarch64-linux = "mise-linux-arm64";
  };

  pin =
    pins.${stdenv.hostPlatform.system}
      or (throw "mise-bin: unsupported system ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "mise";
  version = lib.removePrefix "v" inputs._meta.${pin}.tag;
  src = inputs.${pin};

  nativeBuildInputs = [
    installShellFiles
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  dontStrip = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 bin/mise $out/bin/mise
    installManPage man/man1/mise.1
    mkdir -p $out/lib/mise
    touch $out/lib/mise/.disable-self-update
    runHook postInstall
  '';

  meta.mainProgram = "mise";
}
