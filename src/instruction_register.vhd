----------------------------------------------------------------------------------
-- Company: Istanbul University-Cerrahpasa
-- Engineer: Halime Nur İzmirli
--
-- Create Date: 14.06.2026
-- Design Name: 8-bit CPU
-- Module Name: instruction_register - Behavioral
-- Project Name: VLSI Design - Final Project
-- Target Devices:
-- Tool Versions:
-- Description: 12-bit komut register'ı. ir_load = '1' olduğunda
--              instruction memory'den gelen komutu yakalar ve
--              bir sonraki aşama için tutar.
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
entity instruction_register is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        ir_load : in  STD_LOGIC;                       -- '1' ise yeni komut yüklenir
        ir_in   : in  STD_LOGIC_VECTOR(11 downto 0);  -- Bellekten gelen komut
        ir_out  : out STD_LOGIC_VECTOR(11 downto 0)   -- Saklanan komut
    );
end instruction_register;
architecture Behavioral of instruction_register is
    signal ir_reg : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                -- Senkron sıfırlama: IR = 000000000000
                ir_reg <= (others => '0');
            elsif ir_load = '1' then
                -- Yeni komut yakala (FETCH aşamasında CU tarafından aktif edilir)
                ir_reg <= ir_in;
            end if;
            -- ir_load = '0' ise IR değişmez (DECODE ve EXECUTE boyunca tutulur)
        end if;
    end process;
    ir_out <= ir_reg;
end Behavioral;