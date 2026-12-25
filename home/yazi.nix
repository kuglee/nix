{ lib, pkgs, ... }:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;

  nasPath = if isDarwin then "/Volumes/NAS" else "/mnt/nas";

  tokyoNightRepo = pkgs.fetchFromGitHub {
    owner = "kalidyasin";
    repo = "yazi-flavors";
    rev = "bfd1b37";
    hash = "sha256-j9MCWSK8Xnj3mlbeQZcxkZ+wWQU+CCJfS39Tp8zextE="; 
  };
in
{
  programs.yazi = {
    enable = true;
    initLua = ''
      require("full-border"):setup {
        set = "rounded",
      }
    '';
    plugins = {
      compress = pkgs.fetchFromGitHub {
        owner = "KKV9";
        repo = "compress.yazi";
        rev = "80e5268"; 
        hash = "sha256-9cdA8D/TtwHcLqrtoyIixA0YJmTs+c8FSNrjxp8CYI0=";
      };
      what-size = pkgs.fetchFromGitHub {
        owner = "pirafrank";
        repo = "what-size.yazi";
        rev = "ec94d9a"; 
        hash = "sha256-slM9qypEy8A4l3KodE7bmyixA+1c4X7hgoGcQP7R25k=";
      };
      system-clipboard = pkgs.yaziPlugins.clipboard;
      full-border = pkgs.yaziPlugins.full-border;
    };
    flavors = {
      tokyonight-night = tokyoNightRepo + "/tokyonight-night.yazi";
      tokyonight-day = tokyoNightRepo + "/tokyonight-day.yazi";
    };
    theme.flavor = {
      dark  = "tokyonight-night";
      light = "tokyonight-day";
    };
    settings = {
      mgr = {
        sort_dir_first = false;
      };
      preview = {
        max_width = 1100;
        max_height = 1400;
      };
      plugin = {
        prepend_preloaders = [
          {
            url = "${nasPath}/**";
            run = "noop";
          }
        ];
        prepend_previewers = [
          {
            url = "${nasPath}/**";
            run = "noop";
          }
        ];
      };
    };
    keymap = {
      mgr.prepend_keymap = [
        {
          on   = [ "c" "s" ];
          run  = "plugin what-size";
          desc = "Calc size of selection or cwd";
        }
        {
          on   = [ "c" "a" "a" ];
          run  = "plugin compress";
          desc = "Archive selected files";
        }
        {
          on   = [ "c" "a" "p" ];
          run  = "plugin compress -p";
          desc = "Archive selected files (password)";
        }
        {
          on   = [ "c" "a" "h" ];
          run  = "plugin compress -ph";
          desc = "Archive selected files (password+header)";
        }
        {
          on   = [ "c" "a" "l" ];
          run  = "plugin compress -l";
          desc = "Archive selected files (compression level)";
        }
        {
          on   = [ "c" "a" "u" ];
          run  = "plugin compress -phl";
          desc = "Archive selected files (password+header+level)";
        }
        {
          on   = "y";
          run  = [ "yank" "plugin system-clipboard -- --action=copy" ];
          desc = "Yank selected files to system clipboard (copy)";
        }
        {
          on   = "x";
          run  = [ "yank --cut" "plugin system-clipboard -- --action=copy" ];
          desc = "Yank selected files to system clipboard (cut)";
        }
        {
          on   = "<C-p>";
          run  = [ "plugin system-clipboard -- --action=paste" ];
          desc = "Paste yanked system clipboard files";
        }
      ]
      ++ lib.optionals isDarwin [
        {
          on   = [ "g" "n" ];
          run  = ''shell -- osascript -e 'mount volume "smb://Synology._smb._tcp.local/NAS"' >/dev/null && for i in $(seq 50); do mount | grep -q " on /Volumes/NAS " && break; sleep 0.2; done && ya emit cd /Volumes/NAS'';
          desc = "Mount NAS and go there";
        }
      ]
      ++ lib.optionals (!isDarwin) [
        {
          on   = [ "g" "n" ];
          run  = "cd ${nasPath}"; # mounted on first access, see hosts/nixos/nas.nix
          desc = "Go to NAS";
        }
      ];
    };
  };
}

