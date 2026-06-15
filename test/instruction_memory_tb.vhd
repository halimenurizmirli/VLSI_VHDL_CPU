----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur Izmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: instruction_memory_tb
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: Instruction memory testbench.
--              Checks each address outputs the correct instruction.
--
-- Dependencies: instruction_memory.vhd
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_memory_tb is
end instruction_memory_tb;

architecture Behavioral of instruction_memory_tb is

    component instruction_memory
        Port (
            addr  : in  STD_LOGIC_VECTOR(3 downto 0);
            instr : out STD_LOGIC_VECTOR(11 downto 0)
        );
    end component;

    signal addr  : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal instr : STD_LOGIC_VECTOR(11 downto 0);

begin

    DUT: instruction_memory
        port map (
            addr  => addr,
            instr => instr
        );

    -- Clock yok, kombinasyonel devre, sadece addr degistiriyoruz

    process
    begin
        -- Addr 0: MOVI R0, 5
        -- [11:8]=1011 [7:6]=00 [5:4]=00 [3:0]=0101
        -- Expected: 101100000101
        addr <= "0000";
        wait for 20 ns;

        -- Addr 1: MOVI R1, 3
        -- [11:8]=1011 [7:6]=01 [5:4]=00 [3:0]=0011
        -- Expected: 101101000011
        addr <= "0001";
        wait for 20 ns;

        -- Addr 2: ADD R0, R1   (RD=R0, RS=R1)
        -- [11:8]=0000 [7:6]=00 [5:4]=01 [3:0]=0000
        -- Expected: 000000010000
        addr <= "0010";
        wait for 20 ns;

        -- Addr 3: JMP 0
        -- [11:8]=1111 [7:6]=00 [5:4]=00 [3:0]=0000
        -- Expected: 111100000000
        addr <= "0011";
        wait for 20 ns;

        -- Addr 4: NOP (ADD R0, R0, result unchanged)
        -- [11:8]=0000 [7:6]=00 [5:4]=00 [3:0]=0000
        -- Expected: 000000000000
        addr <= "0100";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;