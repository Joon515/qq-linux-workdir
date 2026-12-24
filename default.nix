{
  pkgs ? import <nixpkgs> { config.allowUnfree = true; },
  qq ? pkgs.qq,
}:
pkgs.symlinkJoin {
  name = qq.name;
  inherit (qq) pname version meta;
  paths = [ qq ];
  nativeBuildInputs = [ pkgs.makeShellWrapper ];
  postBuild = ''
    rm "$out/bin/qq"
    makeShellWrapper ${qq}/bin/qq "$out/bin/qq" \
      --run '${pkgs.coreutils}/bin/mkdir -p -m 700 -- "$HOME/.config/QQ"' \
      --run 'cd -- "$HOME/.config/QQ"'
  '';
}
