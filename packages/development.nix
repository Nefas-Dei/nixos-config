{ pkgs, ... }:

{
  environment.systemPackages = (
    with pkgs;
    [
      zed-editor
      opencode
      cargo
      rustc
      gcc-arm-embedded
      nixd
      perf
      clang
      clang-tools
      nil
      odin
      gh
    ]
  );
}
