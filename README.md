# 🗡️ Knight 1100

![Knight 1100](screenshots/cover.png)

---

## 🇰🇿 Қазақша

**Knight 1100** — пиксельдік 2D платформер. Сен рыцарь ретінде шексіз картада жүгіреді, скелеттерді өлтіреді, алтын жинайды және аман қалуға тырысасың.

### ⚙️ Ойын мүмкіндіктері
- 🏃 Шексіз процедуралық карта
- ⚔️ Скелеттерді қылышпен шабу немесе басына секіру арқылы өлтіру
- 🪙 Алтын монеталарды жинау
- ❤️ Жүректерді жинап өмірді қалпына келтіру
- 💀 Скелет тигенде -25 HP зиян
- 🕳️ Шұңқырға түссең — өлесің
- 🎨 5 түрлі рыцарь скині

### 🎮 Басқару
| Батырма | Әрекет |
|--------|--------|
| `A / ←` | Солға жүру |
| `D / →` | Оңға жүру |
| `Space` | Секіру |
| `F` | Шабу (қылыш) |

### 🚀 Іске қосу
1. [Godot Engine 4](https://godotengine.org/) орнатыңыз
2. Жобаны клондаңыз:
```bash
git clone https://github.com/segamania90-crypto/knight-1100.git
```
3. Godot-та `project.godot` файлын ашыңыз
4. ▶️ Run (F5) басыңыз

---

## 🇷🇺 Русский

**Knight 1100** — пиксельный 2D платформер. Ты играешь за рыцаря на бесконечной карте: сражаешься со скелетами, собираешь золото и стараешься выжить как можно дольше.

### ⚙️ Особенности игры
- 🏃 Бесконечная карта
- ⚔️ Убивай скелетов ударом меча или прыгая на голову
- 🪙 Собирай золотые монеты
- ❤️ Подбирай сердечки для восстановления здоровья
- 💀 Скелет при касании наносит -25 HP
- 🕳️ Упадёшь в яму — погибаешь
- 🎨 5 скинов рыцаря на выбор

### 🎮 Управление
| Клавиша | Действие |
|---------|----------|
| `A / ←` | Влево |
| `D / →` | Вправо |
| `Space` | Прыжок |
| `F` | Атака мечом |

### 🚀 Запуск
1. Установи [Godot Engine 4](https://godotengine.org/)
2. Клонируй репозиторий:
```bash
git clone https://github.com/segamania90-crypto/knight-1100.git
```
3. Открой `project.godot` в Godot
4. Нажми ▶️ Run (F5)

---

## 🇬🇧 English

**Knight 1100** is a pixel-art 2D platformer. Play as a knight on an endless map — fight skeletons, collect gold, and survive as long as you can.

### ⚙️ Features
- 🏃 Endless procedural map
- ⚔️ Kill skeletons with sword attacks or by jumping on their heads
- 🪙 Collect gold coins
- ❤️ Pick up hearts to restore health
- 💀 Skeletons deal -25 HP on contact
- 🕳️ Fall into a pit — instant death
- 🎨 5 knight skins to choose from

### 🎮 Controls
| Key | Action |
|-----|--------|
| `A / ←` | Move Left |
| `D / →` | Move Right |
| `Space` | Jump |
| `F` | Sword Attack |

### 🚀 How to Run
1. Install [Godot Engine 4](https://godotengine.org/)
2. Clone the repository:
```bash
git clone https://github.com/segamania90-crypto/knight-1100.git
```
3. Open `project.godot` in Godot
4. Press ▶️ Run (F5)

---

## 📁 Project Structure

```
├── player/
│   └── player.gd        # Player movement, attack, health, death
├── enemies/
│   └── skeleton.gd      # Skeleton AI, damage, death
├── items/
│   ├── gold.gd          # Gold coin pickup
│   └── heart.gd         # Heart pickup (restores HP)
├── levels/
│   └── level_1.gd       # Infinite map generation
├── menu/
│   └── menu.tscn        # Main menu (Play / Exit)
└── project.godot
```

## 🛠️ Built With
- [Godot Engine 4](https://godotengine.org/) — GDScript
- Pixel art assets

## 📸 Screenshots

| Menu | Gameplay | Combat |
|------|----------|--------|
| ![menu](screenshots/menu.png) | ![gameplay](screenshots/gameplay.png) | ![combat](screenshots/combat.png) |
