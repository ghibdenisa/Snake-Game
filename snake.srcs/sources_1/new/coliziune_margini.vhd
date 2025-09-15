----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.06.2025 15:24:24
-- Design Name: 
-- Module Name: coliziune_margini - Behavioral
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

entity coliziune_margini is
 Port ( snake_x : in STD_LOGIC_VECTOR (9 downto 0);
        snake_y : in STD_LOGIC_VECTOR (8 downto 0);
        col : out STD_LOGIC);
end coliziune_margini;

architecture Behavioral of coliziune_margini is

begin
process(snake_x, snake_y)
    begin
        if (unsigned(snake_x) < 20 or unsigned(snake_x) > 620 or 
            unsigned(snake_y) < 20 or unsigned(snake_y) > 460) then
            col <= '1';
        else
            col <= '0';
        end if;
end process;

end Behavioral;
