# redbear-rice

A repo for all of my rices managed with chezmoi.
- littlebear: minimal dwl + waybar rice
- smoothbear: niri + quickshell rice (abandoned)
- waterbear: hypr + quickshell rice

## Overall Setup
Currently I have it so that there is a start-session
script which takes the name of a profile.
This profile then changes the XDG\_CONFIG\_HOME
and XDG\_CACHE\_HOME to ~/.config/profile/ and
~/.cache/profile respectively. The script also
expects an executable env in .config/profiles/profile/env
which should set the environment variables appropriately
for that session's WM and graphical backend.

I consequently, have all of the configs separated,
but managed by one chezmoi. And the sessions should
be of the form:

[Desktop Entry]
Name=profile
Exec=/home/caleb/.local/bin/start-session profile
Type=Application

## Packages 
I will continue to add to this and plan to write an 
installer in the future for each profile.

## Waterbear
For waterbear you need to add:

```
/etc/pam.d/quickshell-lock:

auth required pam_unix.so

/etc/systemd/logind.conf.d/lid.conf
[Login]
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
HandleLidSwitchDocked=ignore
```

And note that the lid.conf disables the lid for all sessions!

## greeter 
This is to note the changes for the greeter implemented in waterbear.


## waterbear greeter
We are running cage and a qs greeter within it. Consequently, we need to deploy
this qs-qml code to /etc/greeter/quickshell/ and the theming data to
/var/lib/greetd/theme/. The quickshell code will be deployed with a chezmoi
hook, and the theme will be deployed in the set-background script.
Consequently, the theme needs to be json which the greeter reads instead of qml
so that a change to set-background can't give arbitrary code to the greeter to
execute!!!

```
sudo groupadd -f -r greeter-theme
sudo usermod -aG greeter-theme "$USER"

sudo install -d -o root -g greeter-theme -m 2775 \
  /var/lib/greetd/theme
```
This gives the user (in this case caleb) the permission to set the theme of the
system wide greeter - you don't neccessarily want this to be everyone. Thus making
the sync-greeter-theme script work.

### more deployment details
source of truth: all executable configuration is maintained in the chezmoi repository. system deployments are root-owned.
deployment: run `chezmoi apply` followed by `deploy-greeter` after modifying the greeter or shared qml components.
palette synchronisation:
- wallust generates a json palette. 
- `sync-greeter-theme` validates and atomically publishes it to `/var/lib/greetd/theme/colors.json`.
- members of `greeter-theme` may update the palette without elevated privileges.
security: executable QML and writable palette data are kept separate. Configuration deployment requires sudo.

You need to move the greeter into the correct place:
`sudo cp ~/.config/start-greeter /etc/greetd/start-greeter`
`sudo chmod 755 /etc/greetd/start-greeter`
