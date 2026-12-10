<div align="center">

# KDE Plasma & Zsh Dotfiles

**Минималистичная, быстрая и воспроизводимая конфигурация рабочего окружения на базе GNU Stow**

![OS](https://shields.io)
![DE](https://shields.io)
![Shell](https://shields.io)
![Terminal](https://shields.io)

</div>

---

## Состав сборки

| Категория | Компоненты и настройки |
| :--- | :--- |
| **Рабочий стол (KDE)** | Глобальная тема **Lagtrain**, цветовая схема **MateriaDark**, настройки окон KWin |
| **Виджеты и панель** | **Panel Colorizer** (с кастомными пресетами), **Andromeda Launcher**, **Start Next Menu**, **Netspeed Widget** |
| **Живые обои** | Плагин **Smart Video Wallpaper Reborn** (видеофайл добавляется локально) |
| **Терминал и оболочка** | **Kitty** (минималистичный профиль без прозрачности), **Zsh + Oh My Zsh** |
| **Плагины Zsh** | `fzf-tab`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `you-should-use`, `auto-notify`, `zsh-bat`, `fzf-marks`, `k`, `zsh-completions` |
| **CLI-утилиты и редактор** | **Neovim** (на базе `lazy.nvim` + `mason`), **Fastfetch**, **Btop** |
| **Списки пакетов** | Актуальные списки установленных пакетов `apt` и `flatpak` в директории `packages/` |

---

## Структура репозитория

```text
dotfiles/
├── btop/          # Конфигурация системного монитора Btop
├── fastfetch/     # Настройки вывода информации о системе
├── git/           # Обезличенный шаблон конфигурации Git (.gitconfig.example)
├── install.sh     # Скрипт автоматической установки пакетов, плагинов и симлинков
├── kde/           # Конфиги Plasma, KWin, цветовая схема, тема и плазмоиды
├── kitty/         # Конфигурация эмулятора терминала Kitty
├── nvim/          # Конфигурация Neovim (lazy.nvim + LSP)
├── packages/      # Списки пакетов системы (apt и flatpak)
└── zsh/           # Конфигурация оболочки Zsh и биндинги
```

---

## Быстрая установка

1. **Клонируйте репозиторий и запустите установщик:**
   ```bash
   git clone https://github.com/frukt17/dotfiles.git ~/Projects/dotfiles
   cd ~/Projects/dotfiles
   ./install.sh
   ```

2. **Настройте Git под себя (из шаблона):**
   ```bash
   cp git/.gitconfig.example ~/.gitconfig
   ```

3. **Примените тему и обои в KDE Plasma:**
   - Выберите тему **Lagtrain** и цветовую схему **MateriaDark** в *Параметрах системы → Оформление*.
   - Укажите путь к локальному видеофайлу в настройках плагина *Smart Video Wallpaper Reborn*.
