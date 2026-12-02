.PHONY: switch build update fmt

# lets the first run work before nix.conf enables flakes
NIX_RUN := nix --extra-experimental-features 'nix-command flakes' run

ifeq ($(shell uname),Darwin)
FLAKE := .\#mac
# darwin-rebuild only exists after the first switch, so bootstrap through nix run
REBUILD := $(if $(shell command -v darwin-rebuild),darwin-rebuild,$(NIX_RUN) nix-darwin/master\#darwin-rebuild --)
SWITCH := sudo $(REBUILD) switch --flake $(FLAKE)
BUILD := $(REBUILD) build --flake $(FLAKE)
else
FLAKE := .\#berthoogsteyns@work
REBUILD := $(if $(shell command -v home-manager),home-manager,$(NIX_RUN) home-manager/master --)
SWITCH := $(REBUILD) switch -b backup --flake $(FLAKE)
BUILD := $(REBUILD) build --flake $(FLAKE)
endif

switch:
	$(SWITCH)

build:
	$(BUILD)

update:
	nix flake update

fmt:
	nix fmt
