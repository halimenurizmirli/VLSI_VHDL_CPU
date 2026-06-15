----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur Izmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: tb_program_counter
-- Project Name: VLSI Design - Final Project
-- Description: Program Counter Testbench
--              Instruction Format: [11:8] Opcode | [7:6] Dst Reg | [5:4] Src Reg | [3:0] Imm/Addr
--
-- Revision 0.01 - File Created
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_program_counter is
end tb_program_counter;

architecture Behavioral of tb_program_counter is

    component program_counter
        Port (
            clk       : in  STD_LOGIC;
            reset     : in  STD_LOGIC;
            pc_inc    : in  STD_LOGIC;
            pc_load   : in  STD_LOGIC;
            load_addr : in  STD_LOGIC_VECTOR(3 downto 0);
            pc_out    : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal pc_inc    : STD_LOGIC := '0';
    signal pc_load   : STD_LOGIC := '0';
    signal load_addr : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal pc_out    : STD_LOGIC_VECTOR(3 downto 0);

begin

    DUT: program_counter
        port map (
            clk       => clk,
            reset     => reset,
            pc_inc    => pc_inc,
            pc_load   => pc_load,
            load_addr => load_addr,
            pc_out    => pc_out
        );

    clk <= not clk after 5 ns;  -- 10 ns period

    process
    begin
        -- Reset
        reset  <= '1';
        wait for 20 ns;
        reset  <= '0';

        -- pc_out: 0000 -> 0001
        pc_inc <= '1';
        wait for 60 ns;
        pc_inc <= '0';

        wait for 20 ns;
        wait;
    end process;
-- 100 ns ile çalıitır.
-- çıktı 0,1,2,3,4,5,6 olacak.
end Behavioral;