----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur İzmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: data_memory - Behavioral
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: 16 x 4-bit okuma/yazma RAM. Yazma işlemi clock'un
--              yükselen kenarında (senkron), okuma işlemi ise
--              kombinasyonel (anında) gerçekleşir.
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

entity data_memory is
    Port (
        clk        : in  STD_LOGIC;
        mem_read   : in  STD_LOGIC;                       -- '1' ise okuma aktif
        mem_write  : in  STD_LOGIC;                       -- '1' ise yazma aktif
        addr       : in  STD_LOGIC_VECTOR(3 downto 0);   -- Bellek adresi (0-15)
        write_data : in  STD_LOGIC_VECTOR(3 downto 0);   -- Yazılacak veri
        read_data  : out STD_LOGIC_VECTOR(3 downto 0)    -- Okunan veri
    );
end data_memory;

architecture Behavioral of data_memory is

    -- 16 x 4-bit RAM dizisi
    type ram_type is array (0 to 15) of STD_LOGIC_VECTOR(3 downto 0);
    signal ram : ram_type := (others => (others => '0'));

begin

    -- Senkron yazma: clock yükselen kenarında, mem_write = '1' ise yaz
    process(clk)
    begin
        if rising_edge(clk) then
            if mem_write = '1' then
                ram(TO_INTEGER(UNSIGNED(addr))) <= write_data;
            end if;
        end if;
    end process;

    -- Kombinasyonel okuma: mem_read = '1' ise adresteki veriyi anında ver
    read_data <= ram(TO_INTEGER(UNSIGNED(addr))) when mem_read = '1'
                 else (others => '0');

end Behavioral;