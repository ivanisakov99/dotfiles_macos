# dotfiles_macos

Dotfiles for macOS

## Prerequisites

### Configure SSH keys

Follow [GitHub's docs to generate a new SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

### Xcode Command Line Tools

```sh
xcode-select --install
```

### (For ARM Macs) Install Rosetta 2

```sh
softwareupdate --install-rosetta
```

> [!NOTE]
> This will require a reboot.

After the reboot, check if Rosetta is running:

```sh
pgrep -q oahd && echo 'Rosetta running' || echo 'Rosetta not running'
```

### Cloning the Repo

You can clone the repository wherever you want. (I keep it in `~/.dotfiles`)

```sh
mkdir $HOME/.dotfiles && cd $HOME/.dotfiles
git clone git@github.com:ivanisakov99/dotfiles_macos.git .
```

## Installation

### Install Nix

Set up Nix by running the following:

```sh
sh <(curl -L https://nixos.org/nix/install)
```

> NOTE: Reboot the system for the changes to take effect.

### Install Script

From the repo root folder run this to set up dotfiles:

```sh
./install.sh
```

## References

* [MacOS dotfiles course](http://dotfiles.eieio.xyz).

## TODOs

* Terminal Preferences
* Change shell to ZSH
* Dock Preferences
* Mission Control preferences
* Finder show Path Bar
* Trackpad settings
* Git (config, and SSH)
* Alfred (turn off Spotlight shortcut and use for Alfred)
* Snappy (turn off cmd+shift+4 for screenshots and use for Snappy)
