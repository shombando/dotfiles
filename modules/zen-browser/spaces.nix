{ config, ... }:
let
	userName = config.home.username;
	containers = config.programs.zen-browser.profiles.${userName}.containers;
	spaces = {
		"😎" = {
			position = 1000;
			icon = "😎";
			container = containers.vps.id;
		};
		"🔒" = {
			position = 2000;
			icon = "🔒";
			container = containers.proton.id;
		};
		"💩" = {
			position = 3000;
			icon = "💩";
			container = containers.google.id;
		};
	};
in
{
	programs.zen-browser.profiles.${userName}= {
		spacesForce = true;
		spaces = spaces;
	};
}
