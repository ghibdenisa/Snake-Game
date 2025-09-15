----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.05.2025 20:27:38
-- Design Name: 
-- Module Name: numarator - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity numarator is
    Port ( clk, rst, eaten : in STD_LOGIC;
           count : out STD_LOGIC_VECTOR (15 downto 0));
end numarator;

architecture Behavioral of numarator is
signal cnt: std_logic_vector(15 downto 0):= (others => '0');
begin
process(rst, clk, eaten)
    begin
        if rst='1' then
            cnt<=(others => '0');
        elsif rising_edge(clk) then
            if eaten='1' then
                cnt<=cnt+1;
            end if;
        end if;
end process;
count<=cnt;
end Behavioral;
