# BIMU4044 – VLSI Design Final Projesi

FETCH → DECODE → EXECUTE pipeline'ına sahip, 16 komutlu özel ISA'yı destekleyen 4-bit von Neumann CPU'sunun VHDL implementasyonu.

---

## Klasör Yapısı

```
cpu_project/
├── src/                          # Tüm VHDL kaynak dosyaları
│   ├── alu.vhd                   # Öğrenci 1
│   ├── status_register.vhd       # Öğrenci 1
│   ├── register_file.vhd         # Öğrenci 1
│   ├── program_counter.vhd       # Öğrenci 2
│   ├── instruction_memory.vhd    # Öğrenci 2
│   ├── instruction_register.vhd  # Öğrenci 2
│   ├── data_memory.vhd           # Öğrenci 2
│   ├── control_unit.vhd          # Öğrenci 3
│   └── cpu_top.vhd               # Öğrenci 3
│
├── test/                         # Simülasyon dosyaları
│   └── cpu_tb.vhd                # Öğrenci 2 — testbench
│
├── docs/                         # Rapor ve diyagramlar
│   ├── block_diagram.png         # CPU blok diyagramı
│   ├── fsm_diagram.png           # Control Unit FSM diyagramı
│   ├── waveforms/                # Vivado ekran görüntüleri
│   └── report.pdf                # Final raporu
│
├── scripts/                      # Yardımcı araçlar
│   └── assembler.py              # Assembly → makine kodu çevirici
│
├── .gitignore
└── README.md
```

---

## ⚠️ Dikkat Edilmesi Gerekenler

- **Kodlamaya başlamadan önce** `ORTAK_TEKNIK_KARARLAR.md` belgesini okuyun. Sinyal isimleri, port tanımları ve komut formatı orada sabittir.
- **Her bileşen ayrı `.vhd` dosyasında** olmalıdır. İki bileşeni aynı dosyaya koymayın.
- **Sinyal isimlerine kesinlikle uyun.** `ctrl_` prefix'li kontrol sinyalleri ve dahili sinyal isimleri `cpu_top.vhd` ile birebir eşleşmeli.
- **Boş `.gitkeep` dosyalarına dokunmayın**, silinirse klasör GitHub'da görünmez.
