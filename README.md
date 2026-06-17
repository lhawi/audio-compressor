# 🎵 Audio Compressor Script

Batch compress audio files (MP3, OGG, FLAC, WAV) ke format AAC (`.m4a`) menggunakan ffmpeg. Cocok untuk memperkecil ukuran asset audio sebelum dimasukkan ke aplikasi Android.

---

## ✅ Fitur

- Support format input: `.mp3`, `.ogg`, `.flac`, `.wav`
- Output: `.m4a` (AAC), mono, siap pakai di Android
- Laporan ukuran sebelum/sesudah + persentase penghematan
- Bitrate dapat disesuaikan

---

## 📋 Prasyarat

Install ffmpeg (sekali saja):

```powershell
winget install ffmpeg
```

Restart terminal setelah instalasi.

---

## 🚀 Cara Pakai

### 1. Clone atau download repo ini

```powershell
git clone https://github.com/username/audio-compressor.git
cd audio-compressor
```

### 2. Siapkan folder input

Letakkan file audio yang ingin dikompres ke dalam folder `audio_asli/`:

```
audio-compressor/
├── compress_audio.ps1
├── audio_asli/
│   ├── suara1.wav
│   ├── ceramah.mp3
│   └── murottal.ogg
└── audio_hasil/      ← dibuat otomatis
```

### 3. Jalankan script

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\compress_audio.ps1 -InputDir .\audio_asli -OutputDir .\audio_hasil -Bitrate 96k
```

### 4. Contoh output

```
sound_fire                          3095 KB ->      412 KB
sound_ocean                         3061 KB ->      408 KB
sound_river                         5612 KB ->      743 KB
----------------------------------------
Total file  : 3
Ukuran asli : 11.77 MB
Ukuran baru : 1.53 MB
Penghematan : 87%
```

---

## ⚙️ Parameter

| Parameter    | Default     | Keterangan                              |
|--------------|-------------|-----------------------------------------|
| `-InputDir`  | `.\input`   | Folder berisi file audio sumber         |
| `-OutputDir` | `.\output`  | Folder hasil kompres (dibuat otomatis)  |
| `-Bitrate`   | `24k`       | Bitrate AAC target                      |

### Panduan memilih bitrate

| Jenis Audio              | Bitrate Rekomendasi |
|--------------------------|---------------------|
| Ceramah / zikir (speech) | `24k` – `48k`       |
| Murottal Al-Qur'an       | `64k` – `96k`       |
| Musik / sound effect     | `96k` – `128k`      |
| WAV / FLAC lossless      | `96k` – `128k`      |

> **Catatan:** Jangan naikkan bitrate melebihi bitrate asli file — hanya akan memperbesar ukuran tanpa menambah kualitas.

---

## 📱 Integrasi Android

File `.m4a` (AAC) hasil kompres langsung kompatibel dengan Android:

- Letakkan di `res/raw/` atau `assets/`
- Gunakan `MediaPlayer` atau `ExoPlayer` seperti biasa
- Tidak perlu library tambahan

---

## 🔍 Cek bitrate file asli

Sebelum menentukan bitrate target, cek bitrate file sumber:

```powershell
ffprobe nama_file.mp3 2>&1 | Select-String "bitrate"
```

---

## 📄 Lisensi

MIT License — bebas digunakan dan dimodifikasi.
