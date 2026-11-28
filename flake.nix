{
	description = "Fish plugin to intuitively showcase pretty text in output";

	inputs = {
		flake-parts = {
			type = "github";
			owner = "hercules-ci";
			repo = "flake-parts";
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
			perSystem = {
				self',
				pkgs,
				system,
				lib,
				...
			}: {
				packages = let
					pkgName = "fish-decorate";
				in {
					default = self'.packages.${pkgName};
					${pkgName} = pkgs.stdenvNoCC.mkDerivation {
						name = pkgName;
						inherit system;

						src = ./.;
						installPhase = ''${pkgs.lib.getExe pkgs.fish} --no-config --private -- ${./install.fish} ${./.}'';

						meta = {
							description = "Fish plugins: intuitive ANSI formatter and help reference text generator";
							homepage = "https://github.com/Drazape/fish-decorate";
							license = lib.licenses.mit;
							platforms = lib.platforms.linux;
						};
					};
				};
			};
		};
}
