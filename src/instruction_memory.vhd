----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur İzmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: instruction_memory - Behavioral
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: Kombinasyonel ROM. PC'den gelen 4-bit adrese karşılık
--              12-bit komut üretir. İçerik sabit dizi olarak tanımlıdır.
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity instruction_memory is
    Port (
        addr  : in  STD_LOGIC_VECTOR(3 downto 0);   -- PC'den gelen adres
        instr : out STD_LOGIC_VECTOR(11 downto 0)    -- Çıkış: 12-bit komut
    );
end instruction_memory;
architecture Behavioral of instruction_memory is
    -- 12-bit komut dizisi tipi (16 adres)
    type rom_type is array (0 to 15) of STD_LOGIC_VECTOR(11 downto 0);
    -- ============================================================
    -- TEST PROGRAMI (basit)
    --
    -- Komut Formatı: [11:8] Opcode | [7:6] RD | [5:4] RS | [3:0] IMM/ADDR
    --
    -- Adres 0: MOVI R0, 5   → 1011 00 00 0101  → R0 = 5
    -- Adres 1: MOVI R1, 3   → 1011 01 00 0011  → R1 = 3
    -- Adres 2: ADD  R0, R1  → 0000 00 01 0000  → R0 = R0 + R1 = 8
    -- Adres 3: JMP  0       → 1111 00 00 0000  → PC = 0 (başa dön)
    -- Adres 4-15: NOP olarak ADD R0, R0 (sonucu değiştirmez)
    -- ============================================================
    constant ROM : rom_type := (
        0  => "101100000101",   -- MOVI R0, 5
        1  => "101101000011",   -- MOVI R1, 3
        2  => "000000010000",   -- ADD  R0, R1
        3  => "111100000000",   -- JMP  0
        others => "000000000000"  -- NOP (ADD R0, R0 → sonuç değişmez)
    );
begin
    -- Kombinasyonel okuma: adres verildiğinde komut hemen çıkar, clock YOK
    instr <= ROM(TO_INTEGER(UNSIGNED(addr)));
end Behavioral;