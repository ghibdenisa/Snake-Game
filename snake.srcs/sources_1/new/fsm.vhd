----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.06.2025 15:28:42
-- Design Name: 
-- Module Name: fsm - Behavioral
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

entity fsm is
  Port (clk, rst : in STD_LOGIC;
        col_margini : in STD_LOGIC;
        col_corp : in STD_LOGIC;
        game_over: out STD_LOGIC);
end fsm;

architecture Behavioral of fsm is
type game_state is (joc, final);
signal current_state : game_state := joc;
begin
process(clk, rst)
    begin
        if rst = '1' then
            current_state <= joc;
        elsif rising_edge(clk) then
            case current_state is
                when joc =>
                    if col_margini = '1' or col_corp = '1' then
                        current_state <= final;
                    end if;
                when final =>
                    -- R?mâne în final pân? la reset manual
                    null;
            end case;
        end if;
    end process;
    
game_over <= '1' when current_state=final else '0';
end Behavioral;
