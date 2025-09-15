----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.06.2025 13:26:13
-- Design Name: 
-- Module Name: crestere_snake - Behavioral
-- Project Name: 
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
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity crestere_snake is
  Port (clk: in std_logic;
        rst: in std_logic;
        eaten: in std_logic;
        l: out integer range 1 to 100);
end crestere_snake;

architecture Behavioral of crestere_snake is
signal l_int: integer range 1 to 100 := 1;
begin
process(clk, rst)
    begin
        if rst='1' then 
            l_int<=1;
        elsif rising_edge(clk) then 
            if eaten='1' then
                l_int <= l_int +1;
            end if;
       end if;
end process;
l<=l_int;
end Behavioral;
