----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.06.2025 14:36:21
-- Design Name: 
-- Module Name: div - Behavioral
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

entity div is
    Port(clk_in: in  std_logic;
         rst: in  std_logic;   
         clk_out: out std_logic);
end div;

architecture Behavioral of div is
signal count:integer:=0;
signal clk1:std_logic:='0';
signal count2:integer:=0;
signal clk2:std_logic:='0';
begin

process(clk_in, rst)
begin
    if rst='1' then
        count <= 0;
        clk1<= '0';
    elsif rising_edge(clk_in) then
        if count = 5000000 then  -- ~10 Hz daca clk_in = 100 MHz
            clk1<= not clk1;
            count<= 0;
        else
            count<= count + 1;
        end if;
    end if;
end process;

clk_out <= clk1;
end Behavioral;
