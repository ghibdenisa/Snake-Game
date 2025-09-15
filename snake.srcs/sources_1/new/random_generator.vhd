----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.05.2025 19:34:11
-- Design Name: 
-- Module Name: random_generator - Behavioral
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

entity random_generator is
    Port ( clk, rst, eaten : in STD_LOGIC;
           apple_x : out STD_LOGIC_VECTOR (9 downto 0);
           apple_y : out STD_LOGIC_VECTOR (8 downto 0));
end random_generator;

architecture Behavioral of random_generator is
signal rnd_x: STD_LOGIC_VECTOR(9 downto 0) := std_logic_vector(to_unsigned(300, 10));
signal next_rnd_x: STD_LOGIC_VECTOR(9 downto 0); 
signal rnd_y: STD_LOGIC_VECTOR(8 downto 0) := std_logic_vector(to_unsigned(200, 9));
signal next_rnd_y: STD_LOGIC_VECTOR(8 downto 0);

signal counter : unsigned(15 downto 0) := (others => '0');
begin
process(clk, rst)
    begin
        if rst = '1' then
            counter <= (others => '0');
            rnd_x <= std_logic_vector(to_unsigned(300, 10));
            rnd_y <= std_logic_vector(to_unsigned(200, 9));
        elsif rising_edge(clk) then
            counter <= counter+1;
            
           if eaten = '1' then
                next_rnd_x <= std_logic_vector(resize((unsigned(counter(7 downto 0)) mod 32)* 20, 10)); --32 pozitii pt x
                next_rnd_y <= std_logic_vector(resize((unsigned(counter(15 downto 8)) mod 23)* 20, 9)); --23 poz pt y
                
           if unsigned(next_rnd_x) > to_unsigned(620, 10) then
                    rnd_x <= std_logic_vector(to_unsigned(600, 10));
                else
                    rnd_x <= next_rnd_x;
                end if;

                if unsigned(next_rnd_y) > to_unsigned(460, 9) then
                    rnd_y <= std_logic_vector(to_unsigned(440, 9));
                else
                    rnd_y <= next_rnd_y;
                end if;
           end if;  
        end if;
end process;
            

apple_x <= rnd_x;
apple_y <= rnd_y;

end Behavioral;
