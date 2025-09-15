----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.05.2025 11:15:48
-- Design Name: 
-- Module Name: mpg - Behavioral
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
use IEEE.std_logic_unsigned.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mpg is
    Port ( btn, clk : in STD_LOGIC;
           en : out STD_LOGIC);
end mpg;

architecture Behavioral of mpg is
signal cnt: STD_LOGIC_VECTOR(15 downto 0);
signal q1, q2, q3:STD_LOGIC;
begin
process(clk)
    begin
        if rising_edge(clk) then
            if btn /= q1 then
                cnt <= (others => '0');  -- reset daca s-a schimbat starea butonului
            elsif cnt < x"FFFF" then
                cnt <= cnt + 1;
            end if;

            if cnt = x"FFFF" then
                q1 <= btn;  
            end if;
        end if;
    end process;

process(clk, q1, q2, q3)
begin
    if rising_edge(clk) then 
        q2<=q1;
        q3<=q2;
    end if;
end process;

en<=q2 and (not q3);
end Behavioral;
