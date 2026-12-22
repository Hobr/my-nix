.PHONY: boot switch check fmt update history clean

boot:
	nh os boot -a . -- --max-jobs 2 --accept-flake-config

switch:
	nh os switch -a . -- --max-jobs 2 --accept-flake-config

check:
	nix flake check

fmt:
	nix fmt

update:
	nix flake update --accept-flake-config
	git add flake.lock
	pi update --extensions
	git commit -m "Update"

history:
	sudo nix profile history --profile /nix/var/nix/profiles/system

clean:
	nh clean all
