{ den, ... }: {
  den.aspects.tmux = {
    homeManager = {
      programs.tmux = {
        enable = true;
        mouse = true;
        keyMode = "vi";
        baseIndex = 1;
        newSession = true;
        clock24 = true;
        terminal = "tmux-256color";
        extraConfig = ''
          set -as terminal-features ",*:RGB"
        '';
      };
    };
  };
}
