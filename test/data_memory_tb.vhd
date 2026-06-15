----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur Izmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: data_memory_tb
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: Data memory testbench.
--              Scenario 1: Write 0101 to address 0, then read it back
--              Scenario 2: Write 1010 to address 3, then read it back
--              Scenario 3: mem_read=0, read_data must be 0000
--
-- Dependencies: data_memory.vhd
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_memory_tb is
end data_memory_tb;

architecture Behavioral of data_memory_tb is

    component data_memory
        Port (
            clk        : in  STD_LOGIC;
            mem_read   : in  STD_LOGIC;
            mem_write  : in  STD_LOGIC;
            addr       : in  STD_LOGIC_VECTOR(3 downto 0);
            write_data : in  STD_LOGIC_VECTOR(3 downto 0);
            read_data  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal clk        : STD_LOGIC := '0';
    signal mem_read   : STD_LOGIC := '0';
    signal mem_write  : STD_LOGIC := '0';
    signal addr       : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal read_data  : STD_LOGIC_VECTOR(3 downto 0);

begin

    DUT: data_memory
        port map (
            clk        => clk,
            mem_read   => mem_read,
            mem_write  => mem_write,
            addr       => addr,
            write_data => write_data,
            read_data  => read_data
        );

    clk <= not clk after 5 ns;

    process
    begin
        -- Scenario 1: Write 0101 to addr 0, then read back
        -- Expected: read_data = 0101
        addr       <= "0000";
        write_data <= "0101";
        mem_write  <= '1';
        mem_read   <= '0';
        wait for 10 ns;       -- senkron yaz, clock kenarini bekle
        mem_write  <= '0';

        mem_read   <= '1';    -- kombinasyonel oku, aninda gelir
        wait for 20 ns;
        mem_read   <= '0';

        -- Scenario 2: Write 1010 to addr 3, then read back
        -- Expected: read_data = 1010
        addr       <= "0011";
        write_data <= "1010";
        mem_write  <= '1';
        mem_read   <= '0';
        wait for 10 ns;
        mem_write  <= '0';

        mem_read   <= '1';
        wait for 20 ns;
        mem_read   <= '0';

        -- Scenario 3: mem_read = 0, read_data must be 0000
        addr       <= "0000";
        mem_read   <= '0';
        mem_write  <= '0';
        wait for 10 ns;
        
        mem_read   <= '1';
        wait for 10 ns;
        mem_read   <= '0';
        wait for 10 ns;

        wait;
    end process;

end Behavioral;