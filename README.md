<div align="center">

# Debian: KDE Plasma & Zsh Dotfiles

**Минималистичная, быстрая и воспроизводимая конфигурация рабочего окружения на базе GNU Stow**

![OS](https://shields.io/OS-Debian%2013%20%7C%20Fedora-A81D33?style=for-the-badge&logo=linux&logoColor=white)
![DE](https://shields.io/DE-KDE%20Plasma%206-1D99F3?style=for-the-badge&logo=kde&logoColor=white)
![Shell](https://shields.io/Shell-Zsh%20%2B%20Oh%20My%20Zsh-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Terminal](https://shields.io/Terminal-Kitty-EA76CB?style=for-the-badge)

</div>

## Демонстрация и скриншоты

![Live Wallpaper Preview](screenshots/preview.gif)

| Рабочий стол | Терминал (`fastfetch` + `btop`) | Меню (`Andromeda Launcher`) |
| :---: | :---: | :---: |
| ![Desktop](screenshots/desktop.png) | ![Terminal](screenshots/terminal.png) | ![Menu](screenshots/menu.png) |

---

## Состав сборки

| Категория | Компоненты и настройки |
| :--- | :--- |
| **Рабочий стол (KDE)** | Глобальная тема **Breeze Dark**, цветовая схема **MateriaDark**, рамки окон **Plastik**, заставка **Lagtrain** |
| **Виджеты и панель** | **Panel Colorizer** (с кастомными пресетами), **Andromeda Launcher**, **Start Next Menu**, **Netspeed Widget** |
| **Живые обои** | Плагин **Smart Video Wallpaper Reborn** (видеофайл подхватывается автоматически при наличии в `~/Downloads` или `~/Videos`) |
| **Терминал и оболочка** | **Kitty** (минималистичный профиль без прозрачности), **Zsh + Oh My Zsh** |
| **Плагины Zsh** | `fzf-tab`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `you-should-use`, `auto-notify`, `zsh-bat`, `fzf-marks`, `k`, `zsh-completions` |
| **CLI-утилиты и редактор** | **Neovim** (на базе `lazy.nvim` + `mason`), **Fastfetch**, **Btop** |
| **Списки пакетов** | Актуальные списки установленных пакетов `apt` и `flatpak` в директории `packages/` |

---

## Структура репозитория

```text
dotfiles-debian/
├── btop/          # Конфигурация системного монитора Btop
├── fastfetch/     # Настройки вывода информации о системе
├── git/           # Обезличенный шаблон конфигурации Git (.gitconfig.example)
├── install.sh     # Скрипт автоматической установки пакетов, плагинов, тем KDE и симлинков
├── kde/           # Конфиги Plasma, KWin, цветовая схема, тема и плазмоиды
├── kitty/         # Конфигурация эмулятора терминала Kitty
├── nvim/          # Конфигурация Neovim (lazy.nvim + LSP)
├── packages/      # Списки пакетов системы (apt и flatpak)
├── screenshots/   # Превью и скриншоты рабочего окружения для README
└── zsh/           # Конфигурация оболочки Zsh и биндинги
```

---

## Быстрая установка

1. **Клонируйте репозиторий и запустите установщик:**
   ```bash
   git clone https://github.com/frukt17/dotfiles-debian.git ~/Projects/dotfiles-debian
   cd ~/Projects/dotfiles-debian
   ./install.sh
   ```

2. **Настройте Git под себя (из шаблона):**
   ```bash
   cp git/.gitconfig.example ~/.gitconfig
   ```

3. **Живые обои (опционально):**
   - Положите видеофайл обоев в `~/Downloads` или `~/Videos` до запуска `./install.sh` (скрипт пропишет его автоматически) либо укажите вручную в *Параметрах рабочего стола → Обои*.
