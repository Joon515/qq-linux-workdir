# QQ Linux working-directory wrapper

Tencent Linux QQ's AV component writes several configuration files using relative paths. This wrapper starts QQ from `~/.config/QQ` so those files do not appear in the home-directory root. It does not change `HOME`, `--user-data-dir`, or existing chat data.

## Standalone launcher

Make the script executable and put it on `PATH`:

```sh
chmod +x qq-workdir
install -Dm755 qq-workdir ~/.local/bin/qq-workdir
qq-workdir
```

For a QQ installation that is not on `PATH`, set `QQ_BIN`:

```sh
QQ_BIN=/opt/QQ/qq qq-workdir
```

The launcher creates `~/.config/QQ` with mode `700`, changes into it, and then forwards all arguments to QQ. It also preserves URI arguments:

```sh
qq-workdir 'qq://test/example'
```

Quit any already-running QQ tray/background instance before switching launchers. Otherwise QQ may forward the new launch request to the old process, whose working directory cannot be changed.

## Nix

With `<nixpkgs>` configured in `NIX_PATH`, build and run the wrapper around `pkgs.qq`:

```sh
nix-build ./default.nix
./result/bin/qq
```

Or import the expression with a Nix package value:

```nix
let
  qqWorkdir = import ./default.nix { inherit pkgs; };
in
{
  environment.systemPackages = [ qqWorkdir ];
}
```

The Nix wrapper retains the packaged QQ launcher and adds only the directory creation and `cd` steps before it executes the original launcher.
