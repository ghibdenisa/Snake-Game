----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/06/2025 04:17:11 PM
-- Design Name: 
-- Module Name: div_f - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Divizor de frecven?? - împarte ceasul de intrare cu 4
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Decomenteaz? urm?toarea declara?ie de bibliotec? dac? folose?ti
-- func?ii aritmetice cu valori Signed sau Unsigned
--use IEEE.NUMERIC_STD.ALL;

-- Decomenteaz? urm?toarea declara?ie de bibliotec? dac? instan?ezi
-- celule leaf Xilinx în acest cod
--library UNISIM;
--use UNISIM.VComponents.all;

entity div_f is
    Port ( clk_in : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk_out : out STD_LOGIC);
end div_f;

architecture Behavioral of div_f is
    signal count : integer := 0;
    signal clk2 : std_logic := '0';
    signal clk3 : std_logic := '0';
begin

-- Primul divizor: împarte cu 2
process(rst, clk_in)
begin
    if rst = '1' then
        count <= 0;
        clk2 <= '0';
    elsif rising_edge(clk_in) then
        -- Pentru diviziune simpl? cu 2, doar comut?
        clk2 <= not(clk2);
        
        -- Dac? vrei s? împar?i cu un num?r mai mare, decomenteaz? ?i modific?:
        -- if count = 999999 then  -- pentru împ?r?ire cu 2M (1MHz din 100MHz)
        --     clk2 <= not(clk2);
        --     count <= 0;
        -- else
        --     count <= count + 1;
        -- end if;
    end if;
end process;

-- Al doilea divizor: împarte clk2 cu 2 din nou (diviziune total? = 4)
process(rst, clk2)
begin
    if rst = '1' then
        clk3 <= '0';
    elsif rising_edge(clk2) then
        clk3 <= not clk3;
    end if;
end process;

clk_out <= clk3;

end Behavioral;