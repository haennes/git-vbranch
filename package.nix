{
  git,
  makeWrapper,
  stdenv,
  lib,
  ...
}:
stdenv.mkDerivation {
  pname = "git-vbranch";
  name = "git-vbranch";
  src = ./.;
  nativeBuildInputs = [
    makeWrapper
  ];
  buildPhase = ''
    runHook preBuild
    patchShebangs git-vbranch
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin"
    cp git-vbranch "$out/bin"
    runHook postInstall
  '';
  postFixup = ''
    wrapProgram $out/bin/git-vbranch --prefix PATH : ${lib.makeBinPath [ git ]} 
  '';
  meta = {
    description = "'git vbranch' aims at dealing with your topic branches easily.";
    homepage = "https://github.com/haennes/git-vbranch";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    mainProgram = "git-vbranch";
  };
}
