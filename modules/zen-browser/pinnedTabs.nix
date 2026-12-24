{ config, ... }:

let
	userName = config.home.username;
	containers = config.programs.zen-browser.profiles.${userName}.containers;
	spaces = config.programs.zen-browser.profiles.${userName}.spaces;


	pins = {
		"vps" = {
			container = containers.vps.id;
			workspace = spaces."😎".id;
			isGroup = true;
			isFolderCollapsed = true;
      folderIcon = "chrome://browser/skin/zen-icons/selectable/cloud.svg";
			editedTitle = true;
			position = 100;
      pins = {
        "uptime" = {
			    container = containers.vps.id;
          url = "https://status.shom.dev";
          position = 101;
        };
        "ntfy" = {
			    container = containers.vps.id;
          url = "https://ntfy.shom.dev";
          position = 102;
        };
        "umami" = {
			    container = containers.vps.id;
          url = "https://umami.shom.dev";
          position = 103;
        };
        "miniflux" = {
			    container = containers.vps.id;
          url = "https://reader.shom.dev";
          position = 104;
        };
			};
		};
		"local" = {
			container = containers.local.id;
			workspace = spaces."😎".id;
			isGroup = true;
			isFolderCollapsed = true;
      folderIcon = "chrome://browser/skin/zen-icons/selectable/layers.svg";
			editedTitle = true;
			position = 200;
			pins = {
		    "syncthing" = {
			    container = containers.local.id;
			    url = "http://127.0.0.1:8384/";
			    position = 201;
		    };
		    "immich" = {
			    container = containers.local.id;
			    url = "http://127.0.0.1:2283/";
			    position = 202;
		    };
			};
    };
    "apps" = {
      container = containers.fedi.id;
      workspace = spaces."😎".id;
      isGroup = true;
      isFolderCollapsed = false;
      folderIcon = "chrome://browser/skin/zen-icons/selectable/planet.svg";
      editedTitle = true;
      position = 900;
      pins = {
        "tidal" = {
          container = containers.tidal.id;
          url = "https://tidal.com";
          position = 900;
        };
        "readeck" = {
          container = containers.vps.id;
          url = "https://readeck.shom.dev";
          position = 901;
        };
        "forgejo" = {
          container = containers.vps.id;
          url = "https://git.shom.dev";
          position = 902;
        };
        "gts" = {
          container = containers.fedi.id;
          url = "https://gts.shom.dev/settings";
          position = 903;
        };
        "phanpy" = {
          container = containers.fedi.id;
          url = "https://social.shom.dev";
          position = 904;
        };
      };
    };
    "proton" = {
      container = containers.proton.id;
			workspace = spaces."🔒".id;
      isGroup = true;
      isFolderCollapsed = false;
      folderIcon = "chrome://browser/skin/zen-icons/selectable/nuclear.svg";
      editedTitle = true;
      position = 100;
      pins = {
		    "mail" = {
			    container = containers.proton.id;
			    url = "https://mail.proton.me/u/0/inbox";
			    position = 101;
		    };
		    "calendar" = {
			    container = containers.proton.id;
			    url = "https://calendar.proton.me/u/0/";
			    position = 102;
		    };
		    "drive" = {
			    container = containers.proton.id;
			    url = "https://drive.proton.me/u/0/";
			    position = 103;
		    };
      };
    };
    "google" = {
      container = containers.google.id;
			workspace = spaces."💩".id;
      isGroup = true;
      folderIcon = "chrome://browser/skin/zen-icons/selectable/trash.svg";
      isFolderCollapsed = false;
      editedTitle = true;
      position = 100;
      pins = {
		    "gmail" = {
			    container = containers.google.id;
			    url = "https://mail.google.com";
			    position = 100;
		    };
		    "voice" = {
			    container = containers.google.id;
			    url = "https://voice.google.com/u/0/messages";
			    position = 101;
		    };
		    "youtube" = {
			    container = containers.google.id;
			    url = "https://youtube.com";
			    position = 102;
		    };
      };
    };
	};
in {
	programs.zen-browser.profiles.${userName} = {
		pinsForce = true;
		pins = pins;
	};
}
