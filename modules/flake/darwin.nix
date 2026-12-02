{ lib, ... }:
{
  # flake-parts has no darwinModules option; without it, two files defining darwinModules.<x> would collide
  options.flake.darwinModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = { };
  };
}
