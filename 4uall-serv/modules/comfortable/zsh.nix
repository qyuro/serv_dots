{ pkgs, ... }:
{

  users.defaultUserShell = pkgs.zsh;
  programs.zsh = {
    enable = true;
    enableCompletion = true;

    autosuggestions.enable = true;

    syntaxHighlighting.enable = true;
  ohMyZsh = {
      enable = true;
      theme = "";

      plugins = [
        "git"
        "sudo"
        "extract"
        "z"
        "colored-man-pages"
      ];
    };
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = false;

      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[✗](bold red)";
      };

      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
      };
    };
  };
}
