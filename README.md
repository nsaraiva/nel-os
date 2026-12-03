# 💾 nelos

**NelOS** — named after Nelson (yeah, that's me), but standing for **Nothing Ever Loads Operating System**.

It's a hobby x86 operating system kernel built from scratch for learning purposes. The name is a joke, but the effort is real: understand how a computer really works — from boot sectors and GDT/IDT to drivers, memory management, and maybe one day… running **Doom**. 🎮

---

## 🚀 What's inside?

- **32-bit kernel** (`i386`) built with `gcc`, `as`, and `ld`
- **Multiboot2** compliant boot via GRUB
- Custom linker script (`src/linker.ld`)
- Entry point in assembly (`src/boot.s`)
- Kernel core in C (`src/kernel.c`)
- ISO image generation with `grub-mkrescue`
- Emulation with **QEMU**

---

## 📂 Project structure

```
nelos/
├── iso/                    # GRUB config and boot files
│   └── boot/grub/grub.cfg
├── src/                    # Kernel source
│   ├── boot.s              # Assembly boot entry
│   ├── kernel.c            # Kernel main (C)
│   └── linker.ld           # Linker script
├── build/                  # Build output (gitignored)
├── Makefile                # Build system
└── .gitignore
```

---

## 🛠 Requirements

Make sure you have these installed:

- `gcc` (with multilib / 32-bit support)
- `as` (GNU assembler)
- `ld` (GNU linker)
- `grub-mkrescue` (for ISO creation)
- `qemu-system-i386` (for emulation)

---

## ⚡ Quick start

### Build the ISO

```bash
make
```

This compiles `boot.s` and `kernel.c`, links `kernel.elf`, checks it with `grub-file`, and produces:

```
build/nelos-aula1.iso
```

### Run in QEMU

```bash
make run
```

### Debug with QEMU + GDB

```bash
make debug
```

### Clean build artifacts

```bash
make clean
```

---

## 🗺 Roadmap / Dreams

- [x] Basic boot via GRUB (Multiboot2)
- [x] 32-bit protected mode kernel
- [ ] VGA text mode driver
- [ ] GDT / IDT setup
- [ ] Keyboard input
- [ ] Physical memory manager
- [ ] Virtual memory / paging
- [ ] User processes / multitasking
- [ ] File system support
- [ ] **Doom** 🎯 🤪

---

## ⚠️ Disclaimer

This project is for **educational purposes only**. It is not intended for production use. Expect bugs, panics, and missing features — that's part of the fun. 😅

---

## 📄 License

MIT. Feel free to study, modify, and break things.

---

> *"One does not simply write an operating system… but you can try."* 🛠️
