{ inputs, ... }: {
	flake-file.inputs.sops-nix.url = "github:Mic92/sops-nix";
	flake.modules.nixos.secrets = {
		imports = [ inputs.sops-nix.nixosModules.sops ];
		sops = {
			defaultSopsFile = ../../../secrets/secrets.yaml;
			age.keyFile = "/var/lib/sops/age/keys.txt";
		};
	};
		 }
