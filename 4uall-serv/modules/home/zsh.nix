{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    history = {
      size = 50000;
      save = 50000;
      share = true;
      extended = true;

      ignoreDups = true;
      ignoreSpace = true;
    };

    setOptions = [
      "AUTO_CD"
      "AUTO_PUSHD"
      "PUSHD_IGNORE_DUPS"
      "HIST_IGNORE_ALL_DUPS"
      "INTERACTIVE_COMMENTS"
      "NO_BEEP"
    ];

    shellAliases = {
      ll = "ls -lah";
      la = "ls -A";
      ".." = "cd ..";
      "..." = "cd ../..";

      cfile = "wl-copy <";
    };
  };

  # Sheldon — менеджер плагинов
  programs.sheldon = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      shell = "zsh";

      # Порядок важен: Sheldon обрабатывает плагины
      # в порядке их расположения.
      plugins = {
        "00-zsh-defer" = {
          github = "romkatv/zsh-defer";
          use = [ "zsh-defer.plugin.zsh" ];
          apply = [ "source" ];
        };

        "10-fzf-tab" = {
          github = "Aloxaf/fzf-tab";
          use = [ "fzf-tab.plugin.zsh" ];
        };
        "20-history-substring-search" = {
          github = "zsh-users/zsh-history-substring-search";
          apply = [ "defer" ];
        };
        "50-zsh-autosuggestions" = {
          github = "zsh-users/zsh-autosuggestions";
          use = [ "zsh-autosuggestions.zsh" ];
          apply = [ "defer" ];
        };

        "99-zsh-syntax-highlighting" = {
          github = "zsh-users/zsh-syntax-highlighting";
          use = [ "zsh-syntax-highlighting.zsh" ];
          apply = [ "defer" ];
        };
      };

      # Отложенная загрузка
      templates.defer = "{{ hooks?.pre | nl }}{% for file in files %}zsh-defer source \"{{ file }}\"\n{% endfor %}{{ hooks?.post | nl }}";
    };
  };

  # Starship не является плагином Zsh
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = false;
    };
  };

  programs.dircolors = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.fzf.enable = true;

  home.packages = with pkgs; [
    wl-clipboard
  ];
}
