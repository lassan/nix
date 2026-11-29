{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ghostty-bin
    firefox-bin-unwrapped
    colima
    docker
    ares-cli

    # `just deploy nixbox <ip>` drives the NixOS host from here; NixOS ships
    # this with the system, darwin does not.
    # Darwin builds are unsandboxed, so this test reuses /tmp dirs owned by
    # whichever nixbld user ran it last and fails with EACCES.
    (nixos-rebuild.overridePythonAttrs (old: {
      disabledTests = (old.disabledTests or []) ++ ["test_make_tmpdir"];
    }))
  ];
}
