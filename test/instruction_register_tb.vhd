----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur Izmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: instruction_register_tb
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: 12-bit instruction register testbench.
--              Scenario 1: Load ADD R1, R0 instruction
--              Scenario 2: Load SUB R2, R1 instruction
--
-- Dependencies: instruction_register.vhd
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_register_tb is
end instruction_register_tb;

architecture Behavioral of instruction_register_tb is

    component instruction_register
        Port (
            clk     : in  STD_LOGIC;
            reset   : in  STD_LOGIC;
            ir_load : in  STD_LOGIC;
            ir_in   : in  STD_LOGIC_VECTOR(11 downto 0);
            ir_out  : out STD_LOGIC_VECTOR(11 downto 0)
        );
    end component;

    signal clk     : STD_LOGIC := '0';
    signal reset   : STD_LOGIC := '0';
    signal ir_load : STD_LOGIC := '0';
    signal ir_in   : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
    signal ir_out  : STD_LOGIC_VECTOR(11 downto 0);

begin

    DUT: instruction_register
        port map (
            clk     => clk,
            reset   => reset,
            ir_load => ir_load,
            ir_in   => ir_in,
            ir_out  => ir_out
        );

    clk <= not clk after 5 ns;

    process
    begin
        -- Reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- Scenario 1: Load ADD R1, R0
        -- 0000 | 01 | 00 | 0000
        ir_in   <= "000001000000";
        ir_load <= '1';
        wait for 10 ns;
        ir_load <= '0';

        wait for 20 ns;

        -- Scenario 2: Load SUB R2, R1
        -- 0001 | 10 | 01 | 0000
        ir_in   <= "000110010000";
        ir_load <= '1';
        wait for 10 ns;
        ir_load <= '0';

        wait for 20 ns;
        
        reset   <= '1';
        ir_in   <= "111111111111";
        ir_load <= '1';
        wait for 10 ns;
        ir_load <= '0';
        reset   <= '0';
        wait for 20 ns;
 
        wait;
    end process;

end Behavioral;