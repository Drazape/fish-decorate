{
	description = "Fish plugin to intuitively showcase pretty text in output";

	inputs = {
		flake-parts = {
			type = "github";
			owner = "hercules-ci";
			repo = "flake-parts";
			inputs.nixpkgs-lib.follows = "nixpkgs";
		};
		treefmt-nix = {
			type = "github";
			owner = "numtide";
			repo = "treefmt-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixpkgs = {
			type = "github";
			owner = "NixOS";
			repo = "nixpkgs";
			ref = "nixos-unstable";
		};
	};

	outputs = inputs @ {flake-parts, ...}:
		flake-parts.lib.mkFlake {inherit inputs;} {
			systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin"];
			imports = [
				inputs.treefmt-nix.flakeModule
				flake-parts.flakeModules.easyOverlay
			];
			perSystem = {
				config,
				self',
				pkgs,
				system,
				lib,
				...
			}: {
				treefmt.config = {
					projectRootFile = "flake.nix";
					programs =
						lib.attrsets.genAttrs
						[
							# Nix
							"alejandra" # formatting
							"statix" # lint
							"deadnix" # deadcode
							"flake-edit" # autofollow
							# Fish
							"fish_indent"
						]
						(_formatter: {enable = true;});
				};
				overlayAttrs.fish-decorate = config.packages.default;
				packages = let
					pkgName = "fish-decorate";
				in {
					default = self'.packages.${pkgName};
					${pkgName} =
						pkgs.stdenvNoCC.mkDerivation {
							name = pkgName;
							inherit system;

							src = ./.;
							installPhase = ''${pkgs.lib.getExe pkgs.fish} --no-config --private -- ${./install.fish} ${./.}'';

							meta =
								lib.fixedPoints.fix (self: {
										description = "Fish plugins: intuitive ANSI formatter and help reference text generator";
										longDescription = ''
                      Fish library for formatting text in the terminal, providing two complementary plugins:
                      - `format`: intuitively format ANSI escape sequences.
                      - `help-text`: generate formatted console help reference texts.
                    '';
										branch = "main";
										homepage = "https://github.com/Drazape/fish-decorate";
										changelog = self.homepage + "/releases";
										license = lib.licenses.mit;
										sourceProvenance = [lib.sourceTypes.fromSource];
										platforms = lib.platforms.linux;
									});
						};
				};
			};
		};
}
