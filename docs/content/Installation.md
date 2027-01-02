---
comments: true
icon: lucide/download
description: Installation procedure and methods
---

# Installation
Different installation methods that are officially recognised and curated for different scenarios and needs.
*fish-decorate* bundles both the `format` and `help-text` plugins, so installing it provides both.

## Scope
The installation type determines the availability of the program to users
### User
Under this scope, this program is only available to the user the installation is performed for.
#### Automatic: Package Manager
Auto-updates from the package manager  
[**Fisher**](https://github.com/jorgebucaran/fisher "Fish plugin manager"){data-preview}: `#!fish fisher install Drazape/fish-decorate`
#### Manual
Move the directories into your Fish configuration in the home directory (`~/.config/fish/`)

### System
Install *fish-decorate* system-wide; that is, for all users.
#### Automatic
Following are ways to install the program without any user intervention
##### Script (local)
This locally installs the program and updates each time it is run
```fish {title="curl-to-fish script" .no-select}
curl -fsSL 'https://raw.githubusercontent.com/Drazape/fish-decorate/main/install.fish' | run0 fish -NP
```
##### Package Manager
Use a package manager previously installed in your system to manage the installation of the package.
###### NixOS
```nix {hl_lines="4" title="flake.nix"}
{
	inputs = {
		…
		fish-decorate = { type="github"; owner="Drazape"; repo="fish-decorate";	};
		…
	};
	outputs = inputs@{ self, nixpkgs, …, ... }: {
		nixosConfigurations."yourHost" = nixpkgs.lib.nixosSystem {
			specialArgs = { inherit inputs; };
			…
		};
		…
	};
}
```
```nix {hl_lines="6" title="Module with the Fish configuration"}
{ inputs, pkgs, …, ... }: {
	…
	nixpkgs.overlays = [
		inputs.fish-decorate.overlays.default
	];

	environment.systemPackages = [
		…
		pkgs.fish-decorate
		…
	];
	…
};
```

#### Manual
The files must be moved to the vendor (`vendor_*.d`) system-wide path

Package Manager
:   Normal system path managed by the package manager

Local
:   Local directory for non-packaged programs

!!! info "Procedure"
    The installation involves moving Fish files from the directories

    - [`functions`](https://github.com/Drazape/fish-decorate/tree/main/functions){data-preview} (→ `$fish_function_path`)
    - [`completions`](https://github.com/Drazape/fish-decorate/tree/main/completions){data-preview} (→ `$fish_complete_path`)
    - [`conf.d`](https://github.com/Drazape/fish-decorate/tree/main/conf.d){data-preview}

    to the appropriate paths in the host system, depending on the installation type.

    Each file in `functions/` with nested directories must be renamed such that each sub-directory's name is prefixed to it, resulting in a file name of the format: `parentDir_childDir_file`
    !!! tip "Function Name"
        See the function's name in the respective file to obtain the file-name of it (`.fish` suffixed)
