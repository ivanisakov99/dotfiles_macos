# Dotfiles for macOS

## Prerequisites

### Configure SSH keys

Follow
[GitHub's docs to generate a new SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

### Xcode Command Line Tools

Run:

```sh
xcode-select --install
```

Accept the Xcode licence:

```sh
sudo xcodebuild -license accept
```

### (For ARM Macs) Install Rosetta 2

Run:

```sh
softwareupdate --install-rosetta
```

> [!NOTE]
> This will require a reboot.

After the reboot, check if Rosetta is running:

```sh
pgrep -q oahd && echo 'Rosetta running' || echo 'Rosetta not running'
```

## Installation

### Cloning the Repo

Run:

```sh
DOTFILES_DIR="$HOME/.dotfiles" && \
mkdir -pv "$DOTFILES_DIR" && cd "$DOTFILES_DIR" && \
git clone git@github.com:ivanisakov99/dotfiles_macos.git .
```

### Install Nix

Run:

```sh
sh <(curl -L https://nixos.org/nix/install)
```

> [!NOTE]
> May need to reboot the system for the changes to take effect.

### Running the Installation Script

* Run:

    ```sh
    ./install.sh
    ```

> [!NOTE]
> One may face issues with creating the nix partition. The command below should solve it:
>
> ```sh
> sudo mkdir -m 0755 /nix && sudo chown ivan /nix
> ```

## Post-installation

### Safari

* Hover previews for links:

    Enable `Safari` > `View` > `Show Status Bar`.

* Develop menu:

    Enable `Safari` > `Settings` > `Advanced` > `Show features for web developers`.

## Upgrading

* `nix-darwin`

    ```sh
    sudo darwin-rebuild switch --flake .#macbook
    ```

    * Cleaning up old generations:

        ```sh
        sudo nix-collect-garbage -d
        ```

* `home-manager`

```sh
nix run home-manager -- switch --flake .#macbook -b backup
```

* `Homebrew`

```sh
brew upgrade
```

## Updating

* `Nix`

```sh
nix flake update
```

* `Homebrew`

```sh
brew update
```

## References

* [macOS dotfiles course](http://dotfiles.eieio.xyz).
* [Homebrew](https://docs.brew.sh/).
* [Nix](https://nixos.org/):
    * [Nix-Darwin manual](https://nix-darwin.github.io/nix-darwin/manual/)
    * [Home-manager manual](https://nix-community.github.io/home-manager/)
