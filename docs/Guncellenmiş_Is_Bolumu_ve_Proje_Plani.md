# BIMU4044 – VLSI Design Final Projesi
## Güncellenmiş İş Bölümü & Adım Adım Proje Planı

---

## ⚠️ Orijinal İş Bölümündeki Sorun

Arkadaşınızın yaptığı dağılımda **Öğrenci 3'ün yükü çok ağır, Öğrenci 2'nin yükü çok hafif.**

| Öğrenci | Orijinal Görevler | Tahmini Zorluk |
|---------|-------------------|----------------|
| Öğrenci 1 | ALU, Status Register, Register File, Data Memory | ORTA-YÜKSEK |
| Öğrenci 2 | PC, Instruction Memory, IR, Format tasarımı | **DÜŞÜK** ⚠️ |
| Öğrenci 3 | Control Unit (FSM), Top-Level, Testbench | **ÇOK YÜKSEK** ⚠️ |

**Neden dengesiz?**
- PC, IR, Instruction Memory çok kısa ve basit modüller (her biri 20-40 satır VHDL).
- Control Unit (FSM) tek başına en karmaşık bileşen (16 komut için kontrol sinyalleri).
- Üstüne Top-Level entegrasyon + Testbench yazımı eklenince Öğrenci 3 ezilir.

---

## ✅ DENGELENMİŞ YENİ İŞ BÖLÜMÜ

### 🔴 ADIM 0 — Herkes Birlikte (İlk Toplantı, Kodlamadan ÖNCE)

Bu adım kritik. Herkes kodlamaya başlamadan önce aşağıdaki kararları birlikte vermeniz gerekiyor:

1. **Komut Formatını belirleyin:** Kaç bit genişliğinde komut kullanacaksınız? (Önerim: 12-bit)
2. **Bit alanlarını netleştirin:** Hangi bitler opcode, hangileri RD, RS, IMM/ADDR?
3. **Register sayısına karar verin:** 2 register (R0-R1) mi, 4 register (R0-R3) mi?
4. **16 komutun tamamını mı, yoksa seçerek mi?** (Rekabet için: 16'nın tamamı + ekstra komutlar)
5. **Sinyal isimlendirme kuralları:** Herkesin aynı sinyal adlarını kullanması gerekiyor (reg_write_en, alu_op, mem_read, vb.)

> **ÖNEMLİ:** Bu kararlar alınmadan bireysel kodlamaya başlamayın. Aksi halde entegrasyonda çok büyük sorunlar yaşarsınız.

---

### 👤 ÖĞRENCİ 1: Veri Yolu Çekirdeği (ALU Uzmanı)

**Odak:** İşlemcinin hesaplama motoru ve veri depolama.

| Bileşen | Açıklama | Tahmini Satır |
|---------|----------|---------------|
| **ALU** | 16 işlemin tamamı, saf kombinasyonel (clock yok). 4-bit iki operand alır, 4-bit sonuç + bayraklar üretir. | ~120-150 satır |
| **Status Register** | Z, C, V, S bayraklarını clock'un yükselen kenarında tutan modül. | ~25-30 satır |
| **Register File** | 4 adet 4-bit genel amaçlı yazmaç (R0-R3). Dual-read, single-write port. | ~40-50 satır |

**Toplam zorluk: YÜKSEK** (ALU 16 farklı işlemi ve bayrak hesaplamalarını doğru yapmalı)

**Bu kişi şunları bilmeli:**
- Kombinasyonel mantık tasarımı (process bloğu sadece sensitivity list, clock yok)
- Unsigned/signed aritmetik farkı
- Carry, overflow bayraklarının nasıl hesaplandığı

---

### 👤 ÖĞRENCİ 2: Bellek Altyapısı + Test Mimarı

**Odak:** Tüm bellek bileşenleri + CPU'yu test eden testbench ve test programı.

| Bileşen | Açıklama | Tahmini Satır |
|---------|----------|---------------|
| **Program Counter (PC)** | 4-bit, her cycle +1, JZ/JMP'de yeni adres yüklenir. | ~25-30 satır |
| **Instruction Memory** | 16×12-bit (veya daha geniş), sabit dizi olarak tanımlanır. | ~30-40 satır |
| **Instruction Register (IR)** | Fetch'te bellekten gelen komutu tutan register. | ~20 satır |
| **Data Memory (RAM)** | 16×4-bit read/write RAM. LOAD/STORE için. | ~35-40 satır |
| **Test Programı (Assembly)** | 16 komutun tamamını test eden anlamlı bir program yazımı. | Tasarım işi |
| **Testbench (cpu_tb)** | CPU'yu instantiate edip 30+ cycle çalıştıran test ortamı. | ~80-100 satır |

**Toplam zorluk: ORTA-YÜKSEK** (Bireysel bileşenler basit ama testbench + test programı önemli iş)

**Bu kişi şunları bilmeli:**
- Clock senkronlu register tasarımı
- VHDL'de sabit dizi (constant array) tanımlama
- Testbench yazma: clock üretici, reset sinyali, wait deyimleri

---

### 👤 ÖĞRENCİ 3: Kontrol Ünitesi + Entegrasyon Lideri

**Odak:** İşlemcinin beyni olan FSM ve tüm parçaları birleştiren üst modül.

| Bileşen | Açıklama | Tahmini Satır |
|---------|----------|---------------|
| **Control Unit (CU)** | FSM: FETCH → DECODE → EXECUTE. 16 komut için tüm kontrol sinyallerini üretir. | ~150-200 satır |
| **Top-Level Entity (cpu_top)** | Tüm alt bileşenleri structural VHDL ile bağlayan üst modül. Port map'ler. | ~80-120 satır |

**Toplam zorluk: YÜKSEK** (CU en karmaşık tek bileşen, Top-Level her şeyi anlamayı gerektirir)

**Bu kişi şunları bilmeli:**
- FSM tasarımı (state tipi tanımlama, case yapısı)
- Kontrol sinyallerinin ne zaman aktif olacağı
- Component instantiation ve port map söz dizimi

---

### 📊 Yeni Denge Karşılaştırması

| Öğrenci | Görevler | Zorluk |
|---------|----------|--------|
| Öğrenci 1 | ALU + Status Register + Register File | YÜKSEK |
| Öğrenci 2 | PC + Instr. Memory + IR + Data Memory + Testbench + Test Programı | ORTA-YÜKSEK |
| Öğrenci 3 | Control Unit (FSM) + Top-Level Entegrasyon | YÜKSEK |

---

## 📋 ADIM ADIM PROJE PLANI

### Gün 1-2: Temel Hazırlık (Herkes)

**Adım 1: Vivado Kurulumu**
1. Xilinx Vivado'yu bilgisayarınıza kurun (WebPack sürümü ücretsiz, yeterli).
2. Yeni proje oluşturun: File → New Project → RTL Project.
3. Proje adını `cpu_project` yapın.
4. Part seçiminde herhangi bir FPGA seçebilirsiniz (sadece simülasyon yapıyoruz, sentez gerekmez).

**Adım 2: VHDL Dosya Yapısını Oluşturun**
Projede şu dosyalar olacak:
```
cpu_project/
├── alu.vhd              (Öğrenci 1)
├── status_register.vhd  (Öğrenci 1)
├── register_file.vhd    (Öğrenci 1)
├── program_counter.vhd  (Öğrenci 2)
├── instr_memory.vhd     (Öğrenci 2)
├── instr_register.vhd   (Öğrenci 2)
├── data_memory.vhd      (Öğrenci 2)
├── control_unit.vhd     (Öğrenci 3)
├── cpu_top.vhd           (Öğrenci 3)
├── cpu_tb.vhd            (Öğrenci 2)
└── cpu_package.vhd       (Ortak — sabitler ve tipler)
```

**Adım 3: Ortak Kararları Alın**
Bu kararları ilk toplantıda verin ve bir belgeye yazın:

**Önerilen Komut Formatı (12-bit):**
```
Bit [11:8]  → Opcode (4 bit — 16 komut destekler)
Bit [7:6]   → RD - Destination Register (2 bit — 4 register destekler)
Bit [5:4]   → RS - Source Register (2 bit)
Bit [3:0]   → IMM/ADDR - Immediate değer veya adres (4 bit)
```

**Önerilen Register Yapısı:**
- R0, R1, R2, R3 (4 adet 4-bit register)
- 2 bit ile adreslenir (00=R0, 01=R1, 10=R2, 11=R3)

**Kontrol Sinyalleri Listesi (örnek):**
```
reg_write_en  : Register'a yazma izni
alu_op        : ALU işlem seçici (4-bit)
mem_read      : Data Memory'den okuma
mem_write     : Data Memory'ye yazma
mem_to_reg    : Memory'den gelen veriyi register'a yaz
alu_src       : ALU'nun 2. operandı register mi, immediate mı?
pc_load       : PC'ye yeni adres yükle
pc_src        : PC kaynağı (increment mi, jump adresi mi?)
ir_load       : IR'ye yeni komut yükle
status_update : Status Register güncelle
```

---

### Gün 2-3: Bireysel Kodlama Başlangıcı

**Her öğrenci kendi bileşenlerini ayrı ayrı yazar.**

Her VHDL entity şu yapıda olmalı:
```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bileşen_adı is
    Port (
        -- giriş ve çıkışlar buraya
    );
end bileşen_adı;

architecture Behavioral of bileşen_adı is
begin
    -- davranış buraya
end Behavioral;
```

**ÖNEMLİ KURALLAR (hocamız bunları istiyor):**
- Tüm register'lar `rising_edge(clk)` ile çalışmalı
- ALU'da clock OLMAMALI (sadece kombinasyonel)
- IEEE.STD_LOGIC_1164 ve IEEE.NUMERIC_STD kullanılabilir
- Üçüncü parti IP core YASAK
- Entity ve sinyal isimleri açıklayıcı olmalı

---

### Gün 3-4: Bireysel Test

Her öğrenci kendi modülünü ayrı bir mini testbench ile test eder.
Örneğin Öğrenci 1, ALU'yu test etmek için basit bir `alu_tb.vhd` yazar.
Bu bireysel testler zorunlu değil ama entegrasyonda çok büyük zaman kazandırır.

---

### Gün 4-5: Entegrasyon (Öğrenci 3 liderliğinde, herkes katılır)

1. Öğrenci 3, `cpu_top.vhd` dosyasını yazar ve tüm alt bileşenleri bağlar.
2. Öğrenci 2, test programını Instruction Memory'ye gömer.
3. Tüm dosyalar Vivado projesine eklenir.
4. İlk simülasyon çalıştırılır → muhtemelen hatalar çıkar.
5. Hataları birlikte debug edersiniz.

---

### Gün 5-6: Simülasyon + Waveform + Rapor

1. Vivado'da behavioral simulation çalıştırın.
2. Waveform'da her komutun doğru çalıştığını teyit edin.
3. Waveform ekran görüntüleri alın ve hangi bölgenin hangi komuta karşılık geldiğini not edin.
4. Raporu yazın:
   - Blok diyagram (CPU'nun genel şeması)
   - FSM durum geçiş diyagramı
   - Entity-port tabloları
   - Assembly listesi (test programı)
   - Annotated waveform ekran görüntüleri
   - İş bölümü açıklaması
   - Karşılaşılan zorluklar

---

### Gün 6 (16 Haziran): Teslim

- ZIP dosyası oluşturun: `ogrenci1ID_ogrenci2ID_ogrenci3ID.zip`
- İçinde: Vivado proje klasörünün tamamı + rapor
- Canvas'a yükleyin (saat 23:59'dan önce!)

---

### Gün 7 (17 Haziran, 09:25): Sunum

- Vivado'yu açıp canlı simülasyon göstereceksiniz.
- Her grup üyesi kendi yazdığı modülü anlatacak.
- Maksimum 20 dakika.
- Sunum yapmayan öğrenci final sınavından muaf SAYILMAZ.

---

## 🏆 REKABET İÇİN EK STRATEJİLER

Hocamızın duyurusuna göre projeler karşılaştırmalı değerlendirilecek. Öne çıkmak için:

1. **16 komutun TAMAMINI implement edin** (minimum 8, ama 16 yaparak fark yaratın).
2. **Register sayısını 4'e çıkarın** (R0-R3, minimum 2 iken siz 4 yaparsınız).
3. **Ek komutlar ekleyin:**
   - NOP (0 işlemi — pipeline için faydalı)
   - CMP (karşılaştırma — SUB gibi ama sonucu yazmaz, sadece bayrak günceller)
   - ROL/ROR (dairesel kaydırma)
4. **Anlamlı test programı yazın:** Basit toplama yerine sıralama, maksimum bulma, veya Fibonacci gibi daha etkileyici bir program.
5. **Temiz, iyi yorumlanmış kod yazın:** Her satırda ne yapıldığını açıklayan yorumlar.
6. **Raporda profesyonel diyagramlar kullanın:** Blok diyagram ve FSM şeması çizin.

---

## 🔧 CLAUDE İLE ÇALIŞMA REHBERİ

### Claude Web Yeterli mi?
**Evet, Claude Web (şu an kullandığınız arayüz) bu proje için yeterlidir.**

### Claude ile Nasıl Çalışacaksınız?

**Her öğrenci kendi bileşenleri için Claude'a şöyle istekte bulunabilir:**

Örnek istek (Öğrenci 1 için):
> "4-bit ALU entity'si yaz. 16 işlem desteklesin. Opcode 4-bit. İki 4-bit operand alsın. 4-bit sonuç ve Z, C, V, S bayrakları üretsin. Kombinasyonel olsun. VHDL dosyası olarak ver."

**Entegrasyon aşamasında:**
> "Şu 7 entity'yi birleştiren cpu_top.vhd yaz. Port tanımları şunlar: [listele]. Structural VHDL kullan."

**Test aşamasında:**
> "cpu_top entity'sini test eden testbench yaz. Şu test programını instruction memory'ye yükle: [programı ver]. En az 30 clock cycle çalıştır."

### Önemli İpuçları:
- Her bileşeni **ayrı bir sohbette** isteyin (uzun sohbetlerde context kaybolabilir).
- Port tanımlarını Claude'a verirken **önceden kararlaştırdığınız sinyal isimlerini** kullanın.
- Hata aldığınızda Vivado'nun hata mesajını Claude'a yapıştırıp düzeltme isteyin.
