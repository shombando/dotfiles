{ config, pkgs, lib, ... }:
let
  shAliases = {
    #Dir and nav
    ls	 = "eza --long --all --header --no-permissions --group-directories-first --smart-group --total-size";
    "~"	 = "cd ~";
    ".." = "cd ..";
    "-" = "cd -";
    cg	 = "cd `git rev-parse --show-toplevel`";
    cat	 = "bat";
    cp	 = "xcp";
    vi	 = "nvim";
    neofetch = "fastfetch";
    list = "lstr -GgadL=1 --icons"; # --dirs-first --natural-sort not released yet

		#Photos
		#needs imagemagick's montage installed and /etc/imagemagick*/policy.xml's domain.disk.value changed (to 8GB)
		contactsheet = "montage -verbose -background 'black' -fill 'gray' -define jpeg=500x500 -geometry 500x500+2+2 -auto-orient *.jpg -tile 6x contactsheet.png";
		removeGPS = "exiftool -gps*=";

		#Git
		gs = "git status";
		ga = "git add --all";
		gd = "git diff";
		gc = "git commit -m";
		gf = "git fetch -v";
		gF = "git pull -v";
		gp = "git push -v";
		gu = "ga && gc 'update' && gp";
		gl = "git log --graph	 --abbrev-commit --date=relative --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'";

		#Nix
		nupdate			= "nix flake update";
		nsysbuild		= "sudo nixos-rebuild switch --flake .#vm";
		nhomebuild	= "home-manager switch --flake .";
		ndeletegens = "nix-collect-garbage -d";
		ndeleteupto = "nix-collect-garbage --delete-older-than=";
	};

in {
	home.packages = with pkgs; [
    atuin
		bash
		bat
		curl
		dua
		eza
		fastfetch
		htop
		inxi
		jq
		lstr #need to use direct from github due to lack of release
		neovim
		ripgrep
		spaceship-prompt
		tealdeer
		tree
		tmux
		xcp
		zsh
	];

  programs.atuin = {
    enable = true;
    enableBashIntegration = config.programs.bash.enable;
    enableZshIntegration = config.programs.zsh.enable;
    settings = {
      filter_mode = "directory";
      style = "auto";
      enter_accept = true;
    };
  };

  programs.bash = {
		enable = true;
		shellAliases = shAliases;
	};

	# ZSH is available system wide, but I want home.nix to be portable
	programs.zsh = {
		enable = true;
		dotDir = config.xdg.configHome;
		shellAliases = shAliases;
		enableCompletion = true;
		syntaxHighlighting.enable = true;

		initContent = ''
bindkey '^[[A' history-substring-search-up
bindkey '^[OA' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OB' history-substring-search-down

source ${pkgs.spaceship-prompt}/lib/spaceship-prompt/spaceship.zsh
autoload -U promptinit; promptinit

# The following lines were added by compinstall

zstyle ':completion:*' completer _complete _ignored
zstyle ':completion:*' max-errors 2
zstyle :compinstall filename '/home/shom/.config/.compinstall'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Add nix to path on non-NixOS
if [ -e /home/shom/.nix-profile/etc/profile.d/nix.sh ]; then . /home/shom/.nix-profile/etc/profile.d/nix.sh; fi

# Start gnome-keyring
eval $(gnome-keyring-daemon --start --daemonize --components=gpg,pkcs11,secrets,ssh)

export SSH_AUTH_SOCK

mkcd() {
  mkdir -p "$1"
  cd "$1"
}

# A function to visually change directories with lstr
lcd() {
    # Run lstr and capture the selected path into a variable.
    # The TUI will draw on stderr, and the final path will be on stdout.
    local selected_dir
    selected_dir='$(lstr interactive -Ga --icons --expand-level=1' # --dirs-first --natural-sort not released yet

    # If the user selected a path (and didn't just quit), `cd` into it.
    # Check if the selection is a directory.
    if [[ -n '$selected_dir' && -d '$selected_dir' ]]; then
        cd '$selected_dir'
    fi
}
'';

		plugins = [
			{
				# will source zsh-autosuggestions.plugin.zsh
				name = "zsh-autosuggestions";
				src = pkgs.fetchFromGitHub {
					owner = "zsh-users";
					repo = "zsh-autosuggestions";
					rev = "v0.7.0";
					# sha256 = lib.fakeSha256;
					sha256 = "sha256-KLUYpUu4DHRumQZ3w59m9aTW6TBKMCXl2UcKi4uMd7w";
				};
			}
			{
				# will source zsh-history-substring-search.plugin.zsh
				name = "zsh-history-substring-search";
				src = pkgs.fetchFromGitHub {
					owner = "zsh-users";
					repo = "zsh-history-substring-search";
					rev = "v1.1.0";
					# sha256 = lib.fakeSha256;
					sha256 = "sha256-GSEvgvgWi1rrsgikTzDXokHTROoyPRlU0FVpAoEmXG4";
				};
			}
		];
	};
}
