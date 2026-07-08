# GreenWithEnvy (GWE)

![maintained](https://img.shields.io/badge/status-maintained-green)
> Community fork maintained by [arcanelock](https://github.com/arcanelock)
> Original project by [Roberto Leinardi](https://gitlab.com/leinardi/gwe) (archived)

---

## About

GWE is a GTK system utility designed to provide information, control the fans and overclock your NVIDIA video card
and graphics processor.

This repository is a community-maintained fork of the original [GreenWithEnvy](https://gitlab.com/leinardi/gwe)
project, published at [github.com/arcanelock/green-with-envy](https://github.com/arcanelock/green-with-envy).
The Flatpak App ID is `io.github.arcanelock.gwe`.

## 💡 Features



- Show general GPU stats (model name, driver version, gpu/memory/power usage, clocks, temps, etc)
- GPU and Memory overclock offset profiles
- Custom Fan curve profiles
- Change power limit
- Historical data graphs



## 📦 How to get GWE

Resurrection of this previously abandoned project is ongoing! Install from source or build a local Flatpak.
A Flathub release under `io.github.arcanelock.gwe` is not yet available.

### Install from source code



#### Build time dependencies


| Distro     | pkg-config         | Python 3.6+   | gobject-introspection       | meson | ninja-build | appstream-util |
| ---------- | ------------------ | ------------- | --------------------------- | ----- | ----------- | -------------- |
| Arch Linux | pkg-config         | python        | gobject-introspection       | meson | ninja       | appstream-glib |
| Fedora     | pkgconf-pkg-config | python3-devel | gobject-introspection-devel | meson | ninja-build | appstream-util |
| OpenSUSE   | pkgconf-pkg-config | python3-devel | gobject-introspection-devel | meson | ninja-build | appstream-glib |
| Ubuntu     | pkg-config         | python3-dev   | libgirepository1.0-dev      | meson | ninja-build | appstream-util |


Arch Linux:

```bash
sudo pacman -S pkg-config python gobject-introspection meson ninja appstream-glib
```

Fedora:

```bash
sudo dnf install pkgconf-pkg-config python3-devel gobject-introspection-devel meson ninja-build appstream-util
```

OpenSUSE:

```bash
sudo zypper install pkgconf-pkg-config python3-devel gobject-introspection-devel meson ninja-build appstream-glib
```

Ubuntu/Debian:

```bash
sudo apt install pkg-config python3-dev libgirepository1.0-dev meson ninja-build appstream-util
```



#### Run time dependencies


| Distro                                                                                                                 | Python 3.6+ | pip         | gobject-introspection       | libappindicator                 | gnome-shell-extension-appindicator | libdazzle                 |
| ---------------------------------------------------------------------------------------------------------------------- | ----------- | ----------- | --------------------------- | ------------------------------- | ---------------------------------- | ------------------------- |
| Arch Linux                                                                                                             | python      | python-pip  | gobject-introspection       | libappindicator3                | gnome-shell-extension-appindicator | libdazzle                 |
| Fedora                                                                                                                 | python3     | python3-pip | gobject-introspection-devel | libappindicator-gtk3            | gnome-shell-extension-appindicator | libdazzle                 |
| OpenSUSE                                                                                                               | python3     | python3-pip | gobject-introspection       | libappindicator3-1              | gnome-shell-extension-appindicator | typelib-1_0-libdazzle-1_0 |
| Ubuntu                                                                                                                 | python3     | python3-pip | libgirepository1.0-dev      | gir1.2-appindicator3-0.1        | gnome-shell-extension-appindicator | libdazzle-1.0-dev         |
| Debian                                                                                                                 | python3     | python3-pip | libgirepository1.0-dev      | gir1.2-ayatanaappindicator3-0.1 | gnome-shell-extension-appindicator | libdazzle-1.0-dev         |
| [comment](): <> (TODO: confirm if only debian and only KDE-Plasma. Might affect more systems and Desktop Environments) |             |             |                             |                                 |                                    |                           |


Arch Linux:

```bash
sudo pacman -S python python-pip gobject-introspection libappindicator3 gnome-shell-extension-appindicator libdazzle
```

Fedora:

```bash
sudo dnf install python3 python3-pip gobject-introspection-devel libappindicator-gtk3 gnome-shell-extension-appindicator libdazzle
```

OpenSUSE:

```bash
sudo zypper install python3 python3-pip gobject-introspection libappindicator3-1 gnome-shell-extension-appindicator typelib-1_0-libdazzle-1_0
```

Ubuntu:

```bash
sudo apt install python3 python3-pip libgirepository1.0-dev gir1.2-appindicator3-0.1 gnome-shell-extension-appindicator libdazzle-1.0-dev
```

Debian:

```bash
sudo apt install python3 python3-pip libgirepository1.0-dev gir1.2-ayatanaappindicator3-0.1 gnome-shell-extension-appindicator libdazzle-1.0-dev
```

plus all the Python dependencies listed in [requirements.txt](requirements.txt)

For Debian (with KDE-Plasma) we have to use `--break-system-packages`. However, this will break things. Currently only matplotlib.
Then we have to use `sudo pip3 uninstall matplotlib` and then `sudo apt reinstall python3-matplotlib`

For Debian, building the Flatpak locally (see below) is often easier than installing Python dependencies on the system.



#### Clone project and install

If you have not installed GWE yet:

```bash
git clone https://github.com/arcanelock/green-with-envy.git
cd green-with-envy
sudo -H pip3 install -r requirements.txt
meson . build --prefix /usr
ninja -v -C build
sudo ninja -v -C build install
```



#### Update old installation

If you installed GWE from source code previously and you want to update it:

```bash
cd green-with-envy
git pull
sudo -H pip3 install -r requirements.txt
meson . build --prefix /usr
ninja -v -C build
sudo ninja -v -C build install
```



#### Run

Once installed, to start it you can simply execute on a terminal:

```bash
gwe
```



#### ⚠ Bumblebee and Optimus

If you want to use GWE with Bumblebee you need to start it with `optirun` and set the `--ctrl-display` parameter to `:8`:

```bash
optirun gwe --ctrl-display ":8"
```



## ℹ️ TODO

- [x] Show general GPU info
- [x] Show power info
- [x] Show clocks info
- [x] Show GPU temp in both app and app indicator
- [x] Show fan info
- [x] Allow to hide main app window
- [x] Add command line option to start the app hidden
- [x] Add Refresh timeout to settings
- [x] Add command line option to add desktop entry
- [x] About dialog
- [x] Distributing with PyPI
- [x] Show chart of selected fan profile
- [x] Allow to select and apply a fan profile
- [x] Add/Delete/Edit multi speed fan profiles (fan curve)
- [x] Add option to restore last applied fan profile on app startup
- [x] Find better icons for app indicator
- [x] Try to lower resource consumption (mostly caused by `nvidia-settings` invocations)
- [x] Show historical data of most important values in a separate dialog (requires GTK 3.24/GNOME 3.30)
- [x] Add overclock profiles
- [x] Add option to restore last applied overclock profile on app startup
- [ ] Disable unsupported preferences
- [x] Distributing with Flatpak
- [ ] Publishing on Flathub
- [ ] Distributing with Snap
- [x] Check if NV-CONTROL is available and tell the user if is not
- [ ] Add support for multi-GPU
- [ ] Allow to select profiles from app indicator
- [ ] Add support for i18n (internationalization and localization)



## Application entry

To add a desktop entry for the application run the following command (not supported by Flatpak):

```bash
gwe --application-entry
```

If you don't want to create this custom rule you can run gwe as root
(using sudo) but we advise against this solution.
-->

## ⌨️ Command line options


| Parameter              | Description                                 | Source | Flatpak |
| ---------------------- | ------------------------------------------- | ------ | ------- |
| -v, --version          | Show the app version                        | x      | x       |
| --debug                | Show debug messages                         | x      | x       |
| --hide-window          | Start with the main window hidden           | x      | x       |
| --ctrl-display DISPLAY | Specify the NV-CONTROL display              | x      | x       |
| --autostart-on         | Enable automatic start of the app on login  | x      |         |
| --autostart-off        | Disable automatic start of the app on login | x      |         |




## 🖥️ Build, install and run with Flatpak

If you don't have Flatpak installed you can find step by step instructions [here](https://flatpak.org/setup/).

Make sure to have the Flathub remote added to the current user:

```bash
flatpak --user remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```



### Clone the repo

```bash
git clone https://github.com/arcanelock/green-with-envy.git
cd green-with-envy
```

It is possible to build from your local checkout or from the pinned commit in the Flatpak manifest.

### Local repository

```bash
./build.sh --flatpak-local --flatpak-install
```



### Remote repository

```bash
./build.sh --flatpak-remote --flatpak-install
```



### Run

```bash
flatpak run io.github.arcanelock.gwe --debug
```



## ❓ FAQ



### I see some message about CoolBits in the Overclock/Fan profile section, what's that?

Coolbits was a Windows registry hack for Nvidia graphics cards Windows drivers, that allows
tweaking features via the Nvidia driver control panel.
Something similar is available also on Linux and is the only way to enable Overclock and manual Fan control.
To know more about Coolbits and how to enable them click
[here](https://wiki.archlinux.org/index.php/NVIDIA/Tips_and_tricks#Enabling_overclocking)
(to enable both OC and Fan control you need to set it to `12`).

### Can I make the power limit survive a reboot?

GWE cannot set the power limit automatically because, to change this value, root permission is required.  
If your distribution is using systemd, you can easily set the power limit on boot creating a custom service.

Simply create a new file `/etc/systemd/system/nvidia-tdp.timer` and paste the following text inside:

```
[Unit]
Description=Set NVIDIA power limit on boot

[Timer]
OnBootSec=5

[Install]
WantedBy=timers.target
```

Then create another file `/etc/systemd/system/nvidia-tdp.service` and paste the following text inside (replace `XXX` with the power limit value you want to set):

```
[Unit]
Description=Set NVIDIA power limit

[Service]
Type=oneshot
ExecStartPre=/usr/bin/nvidia-smi -pm 1
ExecStart=/usr/bin/nvidia-smi -pl XXX
```

Finally, run the following command:

```
sudo systemctl enable nvidia-tdp.timer
```



### The Flatpak version of GWE is not using my theme, how can I fix it?

To fix this issue install a Gtk theme from Flathub. This way, Flatpak applications will automatically pick the
installed Gtk theme and use that instead of Adwaita.

Use this command to get a list of all the available Gtk themes on Flathub:

```bash
flatpak --user remote-ls flathub | grep org.gtk.Gtk3theme
```

And then just install your preferred theme. For example, to install Yaru:

```
flatpak install flathub org.gtk.Gtk3theme.Yaru
```



### I have installed the app using Flatpak, but all the GWE fields are empty

This issue can be usually solved by closing GWE, executing `flatpak update` and starting GWE again.
This is necessary to be sure to have the latest [org.freedesktop.Platform.GL.nvidia](https://github.com/flathub/org.freedesktop.Platform.GL.nvidia).
If, after the update, all the fields are still empty, feel free to [open a new issue](https://github.com/arcanelock/green-with-envy/issues).

### Why the memory overclock offsets effectively applied does not match the one set in the Nvidia Settings app?

Because Memory Transfer Rate, what Nvidia Settings reports and changes,
is different from the effective Memory Clock, what is actually being
displayed by GWE. It is also what other Windows applications like MSI Afterburner show.
The Memory Transfer Rate is simply double the Memory Clock.

### Where are the settings and profiles stored on the filesystem?


| Installation type | Location                                         |
| ----------------- | ------------------------------------------------ |
| Flatpak           | `$HOME/.var/app/io.github.arcanelock.gwe/`       |
| Source code       | `$XDG_CONFIG_HOME` (usually `$HOME/.config/gwe`) |




### GreenWithEnvy, why using such name?

The name comes from the slogan of the GeForce 8 series, that was "Green with envy".
Nvidia is meant to be pronounced "invidia", which means envy in Latin (and Italian). And their logo is green so, GreenWithEnvy

## 💚 How to help the project

Testing, bug reports, and pull requests are welcome.

### Help is needed for the following topics

- Snap packaging
- Getting the current GTK theme text color
- Making Bumblebee work with Flatpak
- Multi-GPU support
- Internationalization (i18n)

### Can I support this project some other way?

Star the repository on [GitHub](https://github.com/arcanelock/green-with-envy) if you find it useful.
Feedback is always welcome: if you found a bug or would like to suggest a feature,
feel free to open an issue on the [issue tracker](https://github.com/arcanelock/green-with-envy/issues).

## ⚠ Dropped PyPI support

The original project previously distributed development builds using PyPI. That approach is simple
but requires the user to manually install all the non-Python dependencies like cairo, glib, appindicator3, etc.
The historical data feature uses Dazzle, which requires GNOME 3.30+.

**No builds are published on PyPI** for either the original project or this fork. Use source install or Flatpak instead.

### Uninstall pip version

If you have already installed GWE via `pip`, please make sure to uninstall it completely before moving to a newer version:

```bash
pip3 uninstall gwe
rm -rf ~/.config/gwe
```



## ℹ️ Acknowledgements

Thanks to:

- [Roberto Leinardi](https://gitlab.com/leinardi/gwe) for creating the original GreenWithEnvy
- GabMus and TingPing for the huge help with Flatpak
- @999eagle for maintaining the upstream [AUR package](https://aur.archlinux.org/packages/gwe/)
- @tim74 for maintaining the upstream [COPR package](https://copr.fedorainfracloud.org/coprs/atim/gwe/)
- fbcotter for the [py3nvml](https://github.com/fbcotter/py3nvml/) library
- all the devs of the [python-xlib](https://github.com/python-xlib/python-xlib/) library
- tiheum for the [Faenza](https://www.deviantart.com/tiheum/art/Faenza-Icons-173323228) icons set, from which the GWE launcher icon was taken
- all the people that helped test and report bugs on the original project



## 📰 Media coverage

- [OMG! Ubuntu](https://www.omgubuntu.co.uk/2019/02/easily-overclock-nvidia-gpu-on-linux-with-this-new-app) 🇬🇧
- [GamingOnLinux](https://www.gamingonlinux.com/articles/greenwithenvy-an-impressive-tool-for-overclocking-nvidia-gpus.13521) 🇬🇧
- [Phoronix](https://www.phoronix.com/scan.php?page=news_item&px=GreenWithEnvy-0.11-Released) 🇬🇧
- [ComputerBase](https://www.computerbase.de/2019-02/green-envy-uebertakten-nvidia-grafikkarten-linux/) 🇩🇪
- [lffl](https://www.lffl.org/2019/02/overclock-scheda-nvidia-linux.html) 🇮🇹
- [osside blog](https://www.osside.net/2019/02/greenwithenvy-gwe-linux-easy-nvidia-status-overclock/) 🇮🇹
- [Diolinux](https://www.diolinux.com.br/2019/02/greenwithenvy-uma-nova-forma-de-voce-gerenciar-gpu-nvidia.html?m=1) 🇧🇷
- [Blog do Edivaldo](https://www.edivaldobrito.com.br/overclock-em-gpus-nvidia-no-linux/) 🇧🇷
- [Linux Adictos](https://www.linuxadictos.com/greenwithenvy-programa-para-overclocking-en-gpus-nvidia.html) 🇪🇸



## 📝 License

```
This file is part of gwe.

Copyright (c) 2019 Roberto Leinardi
Copyright (c) 2026 arcanelock

gwe is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

gwe is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with gwe.  If not, see <http://www.gnu.org/licenses/>.
```

