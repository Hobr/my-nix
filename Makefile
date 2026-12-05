.PHONY: boot switch deploy check fmt update history clean

boot:
	nh os boot -a . -- --max-jobs 2

switch:
	nh os switch -a . -- --max-jobs 2

deploy:
	deploy .

check:
	nix flake check

fmt:
	nix fmt

update:
	nix flake update --access-tokens "github.com=$$(gh auth token)"
	git add flake.lock
	git commit -m "Update"

history:
	sudo nix profile history --profile /nix/var/nix/profiles/system

clean:
	nh clean all
