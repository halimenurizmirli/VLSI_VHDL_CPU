# ADIM 0 — Ortak Teknik Kararlar Belgesi
# BIMU4044 VLSI Design Final Projesi — 8-bit CPU

> **Bu belge nedir?**
> Bu belge, projede çalışan 3 öğrencinin kodlarının birbiriyle uyumlu olmasını sağlayan
> "sözleşme" belgesidir. Her öğrenci, kendi Claude sohbetine bu belgeyi + proje dökümanını
> yükleyerek kodlamaya başlayacaktır.
>
> **Nasıl kullanılır?**
> 1. Grup olarak bu belgeyi okuyun.
> 2. Değiştirmek istediğiniz yerleri tartışıp güncelleyin.
> 3. Herkes aynı son halini kaydedip kendi sohbetine yüklesin.

---

## 1. GENEL MİMARİ KARARLARI

| Karar | Değer |
|-------|-------|
| Veri genişliği | 4 bit |
| Komut genişliği | 12 bit |
| Register sayısı | 4 adet (R0, R1, R2, R3) |
| Register adresi | 2 bit |
| Opcode genişliği | 4 bit |
| Program Counter genişliği | 4 bit (16 adres) |
| Instruction Memory boyutu | 16 x 12 bit |
| Data Memory boyutu | 16 x 4 bit |
| Pipeline aşamaları | FETCH → DECODE → EXECUTE |
| Clock kenarı | Yükselen kenar (rising_edge) |
| Reset tipi | Senkron, aktif-yüksek (reset = '1' ile sıfırlanır) |

---

## 2. KOMUT FORMATI (12-bit)

```
Bit:  11  10   9   8  |  7   6  |  5   4  |  3   2   1   0
     [   OPCODE     ] | [  RD  ] | [  RS  ] | [  IMM/ADDR  ]
```

| Alan | Bitler | Genişlik | Açıklama |
|------|--------|----------|----------|
| OPCODE | [11:8] | 4 bit | İşlem kodu (16 farklı komut) |
| RD | [7:6] | 2 bit | Hedef register adresi (00=R0, 01=R1, 10=R2, 11=R3) |
| RS | [5:4] | 2 bit | Kaynak register adresi |
| IMM/ADDR | [3:0] | 4 bit | Immediate değer veya bellek/jump adresi |

### Komut Tipine Göre Bit Kullanımı:

**R-Tipi (iki register kullanan): ADD, SUB, AND, OR, XOR**
```
[11:8] Opcode | [7:6] RD | [5:4] RS | [3:0] Kullanılmıyor (0000)
```

**Tek Register Kullanan: NOT, INC, DEC, SHL, SHR**
```
[11:8] Opcode | [7:6] RD | [5:4] Kullanılmıyor (00) | [3:0] Kullanılmıyor (0000)
```

**Immediate Tipi: ADDI, MOVI**
```
[11:8] Opcode | [7:6] RD | [5:4] Kullanılmıyor (00) | [3:0] IMM (4-bit değer)
```

**Memory Tipi: LOAD, STORE**
```
[11:8] Opcode | [7:6] RD | [5:4] Kullanılmıyor (00) | [3:0] ADDR (4-bit adres)
```

**Jump Tipi: JZ, JMP**
```
[11:8] Opcode | [7:6] Kullanılmıyor (00) | [5:4] Kullanılmıyor (00) | [3:0] ADDR (4-bit hedef adres)
```

---

## 3. TAM KOMUT SETİ (16 Komut)

| # | Opcode | Mnemonic | İşlem | Bayraklar | Tip |
|---|--------|----------|-------|-----------|-----|
| 1 | 0000 | ADD RD, RS | RD ← RD + RS | Z, C, V, S | R-Tipi |
| 2 | 0001 | SUB RD, RS | RD ← RD − RS | Z, C, V, S | R-Tipi |
| 3 | 0010 | AND RD, RS | RD ← RD ∧ RS | Z, S | R-Tipi |
| 4 | 0011 | OR RD, RS | RD ← RD ∨ RS | Z, S | R-Tipi |
| 5 | 0100 | XOR RD, RS | RD ← RD ⊕ RS | Z, S | R-Tipi |
| 6 | 0101 | NOT RD | RD ← ¬RD | Z, S | Tek Reg |
| 7 | 0110 | INC RD | RD ← RD + 1 | Z, C, V, S | Tek Reg |
| 8 | 0111 | DEC RD | RD ← RD − 1 | Z, C, V, S | Tek Reg |
| 9 | 1000 | SHL RD | RD ← RD << 1 | Z, S, C | Tek Reg |
| 10 | 1001 | SHR RD | RD ← RD >> 1 | Z, S, C | Tek Reg |
| 11 | 1010 | ADDI RD, IMM | RD ← RD + IMM | Z, C, V, S | Immediate |
| 12 | 1011 | MOVI RD, IMM | RD ← IMM | - | Immediate |
| 13 | 1100 | LOAD RD, ADDR | RD ← Mem[ADDR] | - | Memory |
| 14 | 1101 | STORE RD, ADDR | Mem[ADDR] ← RD | - | Memory |
| 15 | 1110 | JZ ADDR | PC ← ADDR if Z=1 | - | Jump |
| 16 | 1111 | JMP ADDR | PC ← ADDR | - | Jump |

---

## 4. KONTROL SİNYALLERİ

Control Unit'in ürettiği sinyaller ve her komut için değerleri:

| Sinyal Adı | Genişlik | Açıklama |
|------------|----------|----------|
| reg_write_en | 1 bit | '1' ise register'a yazma yapılır |
| alu_op | 4 bit | ALU'ya gönderilen işlem kodu (opcode ile aynı) |
| alu_src | 1 bit | '0': ALU 2. operand = RS register, '1': ALU 2. operand = IMM |
| mem_read | 1 bit | '1' ise Data Memory'den okuma yapılır |
| mem_write | 1 bit | '1' ise Data Memory'ye yazma yapılır |
| mem_to_reg | 1 bit | '0': register'a ALU sonucu yazılır, '1': register'a memory verisi yazılır |
| pc_load | 1 bit | '1' ise PC'ye yeni adres yüklenir (jump) |
| ir_load | 1 bit | '1' ise IR'ye yeni komut yüklenir (fetch aşaması) |
| pc_inc | 1 bit | '1' ise PC bir artırılır |
| status_update | 1 bit | '1' ise Status Register güncellenir |

### Komut Başına Kontrol Sinyalleri:

| Komut | reg_write | alu_src | mem_read | mem_write | mem_to_reg | pc_load | status_update |
|-------|-----------|---------|----------|-----------|------------|---------|---------------|
| ADD | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| SUB | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| AND | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| OR | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| XOR | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| NOT | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| INC | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| DEC | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| SHL | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| SHR | 1 | 0 | 0 | 0 | 0 | 0 | 1 |
| ADDI | 1 | 1 | 0 | 0 | 0 | 0 | 1 |
| MOVI | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| LOAD | 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| STORE | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| JZ | 0 | 0 | 0 | 0 | 0 | (Z=1) | 0 |
| JMP | 0 | 0 | 0 | 0 | 0 | 1 | 0 |

---

## 5. ENTITY PORT TANIMLARI

Aşağıdaki port tanımları, her öğrencinin VHDL kodunda birebir kullanacağı giriş/çıkışlardır.
Sinyal isimleri ve genişlikleri değiştirilmemelidir.

### 5.1. ALU (Öğrenci 1)

```
entity alu is
    Port (
        operand_a  : in  STD_LOGIC_VECTOR(3 downto 0);  -- 1. operand (RD değeri)
        operand_b  : in  STD_LOGIC_VECTOR(3 downto 0);  -- 2. operand (RS veya IMM)
        alu_op     : in  STD_LOGIC_VECTOR(3 downto 0);  -- İşlem seçici (opcode)
        alu_result : out STD_LOGIC_VECTOR(3 downto 0);  -- Sonuç
        zero_flag  : out STD_LOGIC;                      -- Z bayrağı
        carry_flag : out STD_LOGIC;                      -- C bayrağı
        overflow_flag : out STD_LOGIC;                   -- V bayrağı
        sign_flag  : out STD_LOGIC                       -- S bayrağı
    );
end alu;
```

- **SAF KOMBİNASYONEL**: Clock girişi YOK. Process sensitivity list'te sadece operand_a, operand_b, alu_op olacak.

### 5.2. Status Register (Öğrenci 1)

```
entity status_register is
    Port (
        clk           : in  STD_LOGIC;
        reset         : in  STD_LOGIC;
        status_update : in  STD_LOGIC;                      -- '1' ise bayraklar güncellenir
        z_in          : in  STD_LOGIC;                      -- ALU'dan gelen Z
        c_in          : in  STD_LOGIC;                      -- ALU'dan gelen C
        v_in          : in  STD_LOGIC;                      -- ALU'dan gelen V
        s_in          : in  STD_LOGIC;                      -- ALU'dan gelen S
        z_out         : out STD_LOGIC;                      -- Saklanan Z (CU için)
        c_out         : out STD_LOGIC;                      -- Saklanan C
        v_out         : out STD_LOGIC;                      -- Saklanan V
        s_out         : out STD_LOGIC                       -- Saklanan S
    );
end status_register;
```

### 5.3. Register File (Öğrenci 1)

```
entity register_file is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        reg_write_en : in  STD_LOGIC;                       -- Yazma izni
        rd_addr      : in  STD_LOGIC_VECTOR(1 downto 0);   -- Hedef register adresi (2-bit)
        rs_addr      : in  STD_LOGIC_VECTOR(1 downto 0);   -- Kaynak register adresi (2-bit)
        write_data   : in  STD_LOGIC_VECTOR(3 downto 0);   -- Yazılacak veri
        rd_data      : out STD_LOGIC_VECTOR(3 downto 0);   -- RD'nin mevcut değeri (okunur)
        rs_data      : out STD_LOGIC_VECTOR(3 downto 0)    -- RS'nin değeri (okunur)
    );
end register_file;
```

- RD hem okunur hem yazılır. Okuma kombinasyonel, yazma clock senkronlu.

### 5.4. Program Counter (Öğrenci 2)

```
entity program_counter is
    Port (
        clk      : in  STD_LOGIC;
        reset    : in  STD_LOGIC;
        pc_inc   : in  STD_LOGIC;                           -- '1' ise PC = PC + 1
        pc_load  : in  STD_LOGIC;                           -- '1' ise PC = load_addr
        load_addr: in  STD_LOGIC_VECTOR(3 downto 0);       -- Jump hedef adresi
        pc_out   : out STD_LOGIC_VECTOR(3 downto 0)        -- Mevcut PC değeri
    );
end program_counter;
```

### 5.5. Instruction Memory (Öğrenci 2)

```
entity instruction_memory is
    Port (
        addr     : in  STD_LOGIC_VECTOR(3 downto 0);       -- PC'den gelen adres
        instr    : out STD_LOGIC_VECTOR(11 downto 0)        -- Çıkış: 12-bit komut
    );
end instruction_memory;
```

- **SAF KOMBİNASYONEL**: Clock YOK. Adres verildiğinde komut hemen çıkar.
- İçerik VHDL'de sabit dizi (constant array) olarak tanımlanır.

### 5.6. Instruction Register (Öğrenci 2)

```
entity instruction_register is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        ir_load : in  STD_LOGIC;                            -- '1' ise yeni komut yüklenir
        ir_in   : in  STD_LOGIC_VECTOR(11 downto 0);       -- Bellekten gelen komut
        ir_out  : out STD_LOGIC_VECTOR(11 downto 0)         -- Saklanan komut
    );
end instruction_register;
```

### 5.7. Data Memory (Öğrenci 2)

```
entity data_memory is
    Port (
        clk       : in  STD_LOGIC;
        mem_read  : in  STD_LOGIC;                          -- '1' ise okuma
        mem_write : in  STD_LOGIC;                          -- '1' ise yazma
        addr      : in  STD_LOGIC_VECTOR(3 downto 0);      -- Bellek adresi
        write_data: in  STD_LOGIC_VECTOR(3 downto 0);      -- Yazılacak veri
        read_data : out STD_LOGIC_VECTOR(3 downto 0)       -- Okunan veri
    );
end data_memory;
```

### 5.8. Control Unit (Öğrenci 3)

```
entity control_unit is
    Port (
        clk           : in  STD_LOGIC;
        reset         : in  STD_LOGIC;
        opcode        : in  STD_LOGIC_VECTOR(3 downto 0);  -- IR'den gelen opcode [11:8]
        zero_flag     : in  STD_LOGIC;                      -- Status Register'dan Z bayrağı
        -- Kontrol sinyalleri çıkışları:
        ir_load       : out STD_LOGIC;
        pc_inc        : out STD_LOGIC;
        pc_load       : out STD_LOGIC;
        reg_write_en  : out STD_LOGIC;
        alu_src       : out STD_LOGIC;
        alu_op        : out STD_LOGIC_VECTOR(3 downto 0);
        mem_read      : out STD_LOGIC;
        mem_write     : out STD_LOGIC;
        mem_to_reg    : out STD_LOGIC;
        status_update : out STD_LOGIC
    );
end control_unit;
```

- FSM durumları: `type state_type is (FETCH, DECODE, EXECUTE);`
- FETCH: ir_load='1', pc_inc='1'
- DECODE: Tüm sinyaller '0' (opcode okunur, sinyal hazırlanır)
- EXECUTE: opcode'a göre ilgili sinyaller aktif edilir

### 5.9. CPU Top-Level (Öğrenci 3)

```
entity cpu_top is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC
    );
end cpu_top;
```

- Tüm alt bileşenler bu entity içinde instantiate edilir.
- Dahili sinyaller (internal signals) ile bileşenler birbirine bağlanır.

### 5.10. Testbench (Öğrenci 2)

```
entity cpu_tb is
    -- Testbench'te port yoktur
end cpu_tb;
```

- cpu_top'u instantiate eder.
- Clock periyodu: 10 ns (5 ns high, 5 ns low).
- Reset: ilk 20 ns boyunca '1', sonra '0'.
- Minimum 30 clock cycle çalıştırır.

---

## 6. DAHİLİ SİNYAL İSİMLENDİRME KURALLARI

cpu_top.vhd içinde alt bileşenleri bağlayan dahili sinyaller şu isimleri kullanmalıdır:

```vhdl
-- PC sinyalleri
signal pc_current     : STD_LOGIC_VECTOR(3 downto 0);   -- PC çıkışı

-- Instruction sinyalleri
signal instr_current  : STD_LOGIC_VECTOR(11 downto 0);  -- Bellekten gelen komut
signal ir_current     : STD_LOGIC_VECTOR(11 downto 0);  -- IR çıkışı

-- Komut alanları (IR'den ayrıştırılan)
signal opcode         : STD_LOGIC_VECTOR(3 downto 0);   -- ir_current(11 downto 8)
signal rd_addr        : STD_LOGIC_VECTOR(1 downto 0);   -- ir_current(7 downto 6)
signal rs_addr        : STD_LOGIC_VECTOR(1 downto 0);   -- ir_current(5 downto 4)
signal imm_addr       : STD_LOGIC_VECTOR(3 downto 0);   -- ir_current(3 downto 0)

-- Register File sinyalleri
signal rd_data        : STD_LOGIC_VECTOR(3 downto 0);   -- RD okunan değer
signal rs_data        : STD_LOGIC_VECTOR(3 downto 0);   -- RS okunan değer
signal reg_write_data : STD_LOGIC_VECTOR(3 downto 0);   -- Register'a yazılacak veri

-- ALU sinyalleri
signal alu_operand_b  : STD_LOGIC_VECTOR(3 downto 0);   -- ALU 2. operand (RS veya IMM)
signal alu_result     : STD_LOGIC_VECTOR(3 downto 0);   -- ALU sonucu
signal alu_zero       : STD_LOGIC;
signal alu_carry      : STD_LOGIC;
signal alu_overflow   : STD_LOGIC;
signal alu_sign       : STD_LOGIC;

-- Status Register sinyalleri
signal status_z       : STD_LOGIC;                       -- Saklanan Z bayrağı
signal status_c       : STD_LOGIC;
signal status_v       : STD_LOGIC;
signal status_s       : STD_LOGIC;

-- Data Memory sinyalleri
signal mem_read_data  : STD_LOGIC_VECTOR(3 downto 0);   -- Memory'den okunan veri

-- Kontrol sinyalleri
signal ctrl_ir_load       : STD_LOGIC;
signal ctrl_pc_inc        : STD_LOGIC;
signal ctrl_pc_load       : STD_LOGIC;
signal ctrl_reg_write_en  : STD_LOGIC;
signal ctrl_alu_src       : STD_LOGIC;
signal ctrl_alu_op        : STD_LOGIC_VECTOR(3 downto 0);
signal ctrl_mem_read      : STD_LOGIC;
signal ctrl_mem_write     : STD_LOGIC;
signal ctrl_mem_to_reg    : STD_LOGIC;
signal ctrl_status_update : STD_LOGIC;
```

---

## 7. ÖNEMLİ MUX YAPILARI (cpu_top içinde)

**ALU Kaynak MUX (alu_src):**
```vhdl
alu_operand_b <= rs_data WHEN ctrl_alu_src = '0' ELSE imm_addr;
```
- alu_src = '0' → ALU ikinci operandı RS register'dan gelir
- alu_src = '1' → ALU ikinci operandı IMM/ADDR alanından gelir

**Register Yazma Verisi MUX (mem_to_reg):**
```vhdl
reg_write_data <= alu_result WHEN ctrl_mem_to_reg = '0' ELSE mem_read_data;
```
- mem_to_reg = '0' → Register'a ALU sonucu yazılır
- mem_to_reg = '1' → Register'a Memory'den okunan veri yazılır

---

## 8. CLOCK VE RESET KURALLARI

- **Clock periyodu:** 10 ns (testbench'te)
- **Reset:** Senkron, aktif-yüksek. Reset = '1' iken tüm register'lar sıfırlanır.
- **Her clock senkronlu modül** şu şablonu kullanır:

```vhdl
process(clk)
begin
    if rising_edge(clk) then
        if reset = '1' then
            -- sıfırlama
        else
            -- normal işlem
        end if;
    end if;
end process;
```

---

## 9. DOSYA YAPISI

```
cpu_project/
├── alu.vhd                 -- Öğrenci 1
├── status_register.vhd     -- Öğrenci 1
├── register_file.vhd       -- Öğrenci 1
├── program_counter.vhd     -- Öğrenci 2
├── instruction_memory.vhd  -- Öğrenci 2
├── instruction_register.vhd-- Öğrenci 2
├── data_memory.vhd         -- Öğrenci 2
├── control_unit.vhd        -- Öğrenci 3
├── cpu_top.vhd             -- Öğrenci 3
└── cpu_tb.vhd              -- Öğrenci 2
```

---

## 10. SON KONTROL LİSTESİ

Kodlamaya başlamadan önce herkesin kontrol etmesi gerekenler:

- [ ] Bu belgenin son halini 3 kişi de onayladı mı?
- [ ] Herkes aynı komut formatını kullanıyor mu? (12-bit, [11:8] opcode)
- [ ] Port isimleri ve genişlikleri herkes için aynı mı?
- [ ] Clock ve reset kuralları anlaşıldı mı? (rising_edge, senkron reset)
- [ ] ALU'nun clock'suz olacağı anlaşıldı mı?
- [ ] Instruction Memory'nin clock'suz olacağı anlaşıldı mı?
- [ ] ctrl_ prefix'li kontrol sinyali isimleri kabul edildi mi?
