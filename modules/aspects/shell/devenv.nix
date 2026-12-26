{ den, ... }: {
  den.aspects.devenv = {
    homeManager = { pkgs, ... }: {
      programs.devenv = {
        enable = true;

        # TODO: Remove this temporary override once nixpkgs fixes devenv's
        # nix-fetchers build against libgit2 2.0.0.
        package = pkgs.devenv.override {
          nixVersions = pkgs.nixVersions // {
            nixComponents_git = pkgs.nixVersions.nixComponents_git.overrideScope (
              _: prev: {
                nix-fetchers = prev.nix-fetchers.override {
                  libgit2 = pkgs.libgit2;
                };
              }
            );
          };
        };
        # END

        enableFishIntegration = true;
        enableBashIntegration = true;
        enableZshIntegration = true;
      };
    };
  };
}
