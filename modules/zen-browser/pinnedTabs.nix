{ config, ... }:

let
	userName = config.home.username;
	containers = config.programs.zen-browser.profiles.${userName}.containers;
	spaces = config.programs.zen-browser.profiles.${userName}.spaces;

	pinnedFolders = {
		vpsFolder = {
			container = containers.vps.id;
			workspace = spaces."😎".id;
			isGroup = true;
			isFolderCollapsed = true;
			editedTitle = true;
			position = 100;
      pins = {
        "uptime" = {
          container = containers.vps.id;
          workspace = spaces."😎".id;
          folderParentid =pinnedFolders.vpsFolder.id;
          url = "https://status.shom.dev";
          position = 101;
        };
        "ntfy" = {
          container = containers.vps.id;
          workspace = spaces."😎".id;
          folderParentid =pinnedFolders.vpsFolder.id;
          url = "https://ntfy.shom.dev";
          position = 102;
        };
        "umami" = {
          container = containers.vps.id;
          workspace = spaces."😎".id;
          folderParentid =pinnedFolders.vpsFolder.id;
          url = "https://umami.shom.dev";
          position = 103;
        };
        "miniflux" = {
          container = containers.vps.id;
          workspace = spaces."😎".id;
          folderParentid =pinnedFolders.vpsFolder.id;
          url = "https://reader.shom.dev";
          position = 104;
        };
			};
		};
		localFolder = {
			container = containers.local.id;
			workspace = spaces."😎".id;
			isGroup = true;
			isFolderCollapsed = true;
			editedTitle = true;
			position = 200;
			pin = {
		    "syncthing" = {
			    container = containers.local.id;
			    workspace = spaces."😎".id;
			    folderParentid =pinnedFolders.localFolder.id;
			    url = "http://127.0.0.1:8384/";
			    position = 201;
		    };
		    "immich" = {
			    container = containers.local.id;
			    workspace = spaces."😎".id;
			    folderParentid =pinnedFolders.localFolder.id;
			    url = "http://127.0.0.1:2283/";
			    position = 202;
		    };
			};
		};
	};

	pins = {
		"mail" = {
			container = containers.proton.id;
			workspace = spaces."🔒".id;
			url = "https://mail.proton.me/u/0/inbox";
			position = 101;
		};
		"calendar" = {
			container = containers.proton.id;
			workspace = spaces."🔒".id;
			url = "https://calendar.proton.me/u/0/";
			position = 102;
		};
		"drive" = {
			container = containers.proton.id;
			workspace = spaces."🔒".id;
			url = "https://drive.proton.me/u/0/";
			position = 103;
		};
		"gmail" = {
			container = containers.google.id;
			workspace = spaces."💩".id;
			url = "https://mail.google.com";
			position = 100;
		};
		"voice" = {
			container = containers.google.id;
			workspace = spaces."💩".id;
			url = "https://voice.google.com/u/0/messages";
			position = 101;
		};
		"youtube" = {
			container = containers.google.id;
			workspace = spaces."💩".id;
			url = "https://youtube.com";
			position = 102;
		};
		"tidal" = {
			container = containers.tidal.id;
			workspace = spaces."😎".id;
			url = "https://tidal.com";
			position = 900;
		};
		"readeck" = {
			container = containers.vps.id;
			workspace = spaces."😎".id;
			url = "https://readeck.shom.dev";
			position = 901;
		};
		"forgejo" = {
			container = containers.vps.id;
			workspace = spaces."😎".id;
			url = "https://git.shom.dev";
			position = 902;
		};
		"gts" = {
			container = containers.fedi.id;
			workspace = spaces."😎".id;
			url = "https://gts.shom.dev/settings";
			position = 903;
		};
		"phanpy" = {
			container = containers.fedi.id;
			workspace = spaces."😎".id;
			url = "https://social.shom.dev";
			position = 904;
		};
	};
in {
	programs.zen-browser.profiles.${userName} = {
		pinsForce = true;
		pins = pins;
	};
}
