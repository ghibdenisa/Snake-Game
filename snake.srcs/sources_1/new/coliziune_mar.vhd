----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.05.2025 19:30:51
-- Design Name: 
-- Module Name: coliziune_mar - Behavioral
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

entity coliziune_mar is
    Port ( snake_x, apple_x : in STD_LOGIC_VECTOR (9 downto 0);
           snake_y, apple_y : in STD_LOGIC_VECTOR (8 downto 0);
           eaten : out STD_LOGIC);
end coliziune_mar;

architecture Behavioral of coliziune_mar is

begin
process(snake_x, snake_y, apple_x, apple_y)
    begin
        if (unsigned(snake_x) <= unsigned(apple_x) + 19) and
        (unsigned(snake_x) + 19 >= unsigned(apple_x)) and
        (unsigned(snake_y) <= unsigned(apple_y) + 19) and
        (unsigned(snake_y) + 19 >= unsigned(apple_y)) then
            eaten <= '1';
        else
            eaten <= '0';
        end if;
    end process;

end Behavioral;
