----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur İzmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: instruction_register
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description:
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
 
entity program_counter is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        pc_inc    : in  STD_LOGIC;                         -- '1' ise PC = PC + 1
        pc_load   : in  STD_LOGIC;                         -- '1' ise PC = load_addr
        load_addr : in  STD_LOGIC_VECTOR(3 downto 0);     -- Jump hedef adresi
        pc_out    : out STD_LOGIC_VECTOR(3 downto 0)       -- Mevcut PC değeri
    );
end program_counter;
 
architecture Behavioral of program_counter is
    signal pc_reg : UNSIGNED(3 downto 0) := (others => '0');
 
begin
   process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                pc_reg <= "0000";
            elsif pc_load = '1' then
                pc_reg <= UNSIGNED(load_addr);
            elsif pc_inc = '1' then
                pc_reg <= pc_reg + 1;
            end if;
        end if;
    end process;
 

    pc_out <= STD_LOGIC_VECTOR(pc_reg);
 
end Behavioral;