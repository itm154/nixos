{ den, ... }: {
  den.aspects.zsh = {
    homeManager = { pkgs, lib, ... }: {
      programs.zsh = {
        enable = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        history.extended = true;

        plugins = [
          {
            name = "fzf-tab";
            src = pkgs.zsh-fzf-tab;
            file = "share/fzf-tab/fzf-tab.plugin.zsh";
          }
          {
            name = "zsh-autopair";
            src = pkgs.zsh-autopair;
            file = "share/zsh/zsh-autopair/autopair.zsh";
          }
          {
            name = "vi-mode";
            src = pkgs.zsh-vi-mode;
            file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
          }
        ];

        initContent =
          let
            # Refer to: https://home-manager-options.extranix.com/?query=zsh.initContent&release=master
            zshBeforeInit = lib.mkOrder 550 ''
              ZVM_INIT_MODE=sourcing
            '';

            zshAfterInit = lib.mkOrder 1500 ''
              zstyle ':fzf-tab:*' use-fzf-default-opts yes
              zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
            '';
          in
          lib.mkMerge [
            zshBeforeInit
            zshAfterInit
          ];

        shellAliases = {
          ls = "${pkgs.eza}/bin/eza -al --color=always --group-directories-first --icons auto";
          la = "${pkgs.eza}/bin/eza -a --color=always --group-directories-first --icons auto";
          ll = "${pkgs.eza}/bin/eza -l --color=always --group-directories-first --icons auto";
          lt = "${pkgs.eza}/bin/eza -aT --color=always --group-directories-first --icons auto";
          "l." = "${pkgs.eza}/bin/eza -a | grep -e '^\\.'";
          ".." = "cd ..";
        };
      };
    };
  };
}
