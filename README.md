# Top-Down Game (Brackeys) — Knight Parkour

Game 2D yang dikembangkan menggunakan **Godot Engine** dengan aset dan referensi dari tutorial **Brackeys**.

**Status:** Selesai  
**Play Demo (Browser):** https://naufal-trycom.itch.io/knight-parkour

---

## Tujuan Project

Project ini dibuat untuk mempelajari dan mengimplementasikan dasar-dasar pengembangan game di Godot Engine, meliputi:
- Pengelolaan scene dan node di Godot.
- Kontrol dan animasi karakter pemain.
- Sistem skor dan pengumpulan item (koin).
- Implementasi musuh, rintangan (*killzone*), serta reset permainan.
- Pengaturan audio (musik latar dan efek suara) menggunakan *Audio Bus*.
- Pembuatan *Main Menu* untuk memulai permainan.

---

## Apa Saja yang Dikerjakan & Fitur yang Ada

1. **Main Menu**
   - `Scenes/main_menu.tscn` & `Script/play.gd`: Halaman menu utama untuk memulai permainan.
2. **Karakter Pemain (Player)**
   - `Scenes/player.tscn` & `Script/player.gd`: Mengatur pergerakan, fisika, dan animasi karakter pemain.
3. **Level & Pengelola Permainan (Game Manager)**
   - `Scenes/game.tscn` (Tutorial), `Scenes/level_1.tscn` (Level 1), `Scenes/level_2.tscn` (Level 2), `Scenes/platform.tscn`, & `Script/game_manager.gd`: Menyusun arena permainan bertingkat dengan tingkat kesulitan, jumlah koin, dan musuh yang meningkat di setiap level, serta mengelola skor dan perpindahan level.
4. **Item Koleksi (Coin) & Progres Skor**
   - `Scenes/coin.tscn` & `Script/coin.gd`: Koin yang dapat diambil pemain untuk menambah skor. Koin yang sudah diambil dan skor tetap tersimpan meskipun pemain mati, sehingga permainan berlanjut tanpa mengulang koin dari awal.
5. **Win Screen**
   - `Scenes/win_screen.tscn` & `Script/win_screen.gd`: Muncul otomatis ketika seluruh koin berhasil dikumpulkan. Setelah jeda 1 detik (agar animasi dan SFX koin terakhir selesai), game di-freeze dan *Win Screen* tampil sebagai overlay transparan di atas map dengan tombol **Next Level** (untuk lanjut ke level berikutnya), **Play Again**, dan **Main Menu**.
6. **Musuh & Rintangan**
   - `Scenes/slime.tscn` & `Script/slime.gd`: Musuh slime yang bergerak di dalam level.
   - `Scenes/killzone.tscn` & `Script/killzone.gd`: Zona bahaya yang memicu kekalahan/reset posisi pemain saat disentuh (skor dan koin yang sudah diambil tetap terjaga).
7. **Audio & Musik**
   - `Scenes/music.tscn` & `default_bus_layout.tres`: Pengaturan musik latar dan jalur audio (*Audio Bus*).
8. **Aset (`Asset/`)**
   - `Asset/sprites/`: Sprite karakter (`knight.png`), musuh (`slime_green.png`, `slime_purple.png`), koin, buah, platform, dan tileset dunia.
   - `Asset/fonts/`: Font *PixelOperator8*.
   - `Asset/music/` & `Asset/sounds/`: Musik latar (`time_for_adventure.mp3`) dan efek suara (`coin.wav`, `jump.wav`, `hurt.wav`, `explosion.wav`, `power_up.wav`, `tap.wav`).

---

## Struktur Folder

```text
├── Asset/              # Sprite, font, musik, dan efek suara
├── Scenes/             # Scene Godot (main_menu, game, player, coin, slime, killzone, platform, music)
├── Script/             # Script GDScript untuk masing-masing scene
├── default_bus_layout.tres
└── project.godot
```

---

## Cara Menjalankan

1. Buka **Godot Engine**.
2. Pilih **Import** dan arahkan ke file `project.godot` di folder project ini.
3. Jalankan project dengan menekan **F5** (atau tombol **Play**).
