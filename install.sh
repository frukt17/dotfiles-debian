#!/bin/bash
set -e

cd "$(dirname "$0")" || exit 1

echo "=== 1. Установка базовых утилит и Stow ==="
if command -v apt >/dev/null; then
    sudo apt update && sudo apt install -y bat btop curl eza fastfetch fzf git kitty neovim ripgrep stow unzip zoxide zsh
elif command -v dnf >/dev/null; then
    sudo dnf install -y bat btop curl eza fastfetch fzf git kitty neovim ripgrep stow unzip zoxide zsh
fi

echo "=== 2. Установка Oh My Zsh и плагинов ==="
GH="https://github.com"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    git clone --depth=1 "$GH/ohmyzsh/ohmyzsh.git" "$HOME/.oh-my-zsh"
fi

mkdir -p "$ZSH_CUSTOM/plugins"
for repo in \
    zsh-users/zsh-autosuggestions \
    zsh-users/zsh-syntax-highlighting \
    zsh-users/zsh-completions \
    Aloxaf/fzf-tab \
    MichaelAquilina/zsh-you-should-use \
    MichaelAquilina/zsh-auto-notify \
    fdellwing/zsh-bat \
    urbainvaes/fzf-marks \
    supercrabtree/k; do
    name=$(basename "$repo")
    if [ ! -d "$ZSH_CUSTOM/plugins/$name" ]; then
        git clone --depth=1 "$GH/$repo.git" "$ZSH_CUSTOM/plugins/$name"
    fi
done

echo "=== 3. Развертывание CLI-конфигов через Stow ==="
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    mv "$HOME/.zshrc" "$HOME/.zshrc.bak"
fi
rm -f "$HOME/.zshrc"

for pkg in zsh kitty fastfetch nvim btop; do
    stow -v --restow -t "$HOME" "$pkg"
done

ZSH_PATH=$(command -v zsh || true)
if [ -n "$ZSH_PATH" ] && [ "$SHELL" != "$ZSH_PATH" ]; then
    chsh -s "$ZSH_PATH"
fi

echo "=== 4. Установка конфигов, плазмоидов и тем KDE Plasma ==="
mkdir -p "$HOME/.config" "$HOME/.local/share"
cp -rf --remove-destination kde/.local/share/* "$HOME/.local/share/"

if command -v plasma-apply-lookandfeel >/dev/null; then
    plasma-apply-lookandfeel -a org.kde.breezedark.desktop
fi
if command -v plasma-apply-colorscheme >/dev/null; then
    plasma-apply-colorscheme MateriaDark
fi

cp -rf --remove-destination kde/.config/* "$HOME/.config/"

if command -v kwriteconfig6 >/dev/null; then
    kwriteconfig6 --file ksplashrc --group KSplash --key Theme Lagtrain
    kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
    kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme kwin4_decoration_qml_plastik
fi

WALLPAPER_FILE=$(find "$HOME/Загрузки" "$HOME/Downloads" "$HOME/Видео" "$HOME/Videos" "$HOME/Projects" -maxdepth 4 -name "mylivewallpapers-com-Samurai-Sword-Vagabond-4K.mp4" 2>/dev/null | head -n 1 || true)
if [ -n "$WALLPAPER_FILE" ]; then
    sed -i "s|mylivewallpapers-com-Samurai-Sword-Vagabond-4K.mp4|$WALLPAPER_FILE|g" "$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"
fi

if [ -n "$DISPLAY" ] || [ -n "$WAYLAND_DISPLAY" ]; then
    if command -v qdbus6 >/dev/null; then
        qdbus6 org.kde.KWin /KWin reconfigure
    fi
    systemctl --user restart plasma-plasmashell 2>/dev/null || true
fi

echo "Готово! Скопируйте git/.gitconfig.example в ~/.gitconfig и укажите свои имя/почту."
