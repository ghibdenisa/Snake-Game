----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.06.2025 15:26:23
-- Design Name: 
-- Module Name: coliziune_corp - Behavioral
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

entity coliziune_corp is
  Port (clk, rst : in STD_LOGIC;
        snake_x : in STD_LOGIC_VECTOR (9 downto 0);
        snake_y : in STD_LOGIC_VECTOR (8 downto 0);
        rd_addr : out integer range 0 to 99;
        segment_x : in STD_LOGIC_VECTOR (9 downto 0);
        segment_y : in STD_LOGIC_VECTOR (8 downto 0);
        lungime : in integer range 1 to 100;
        collision : out STD_LOGIC );
end coliziune_corp;

architecture Behavioral of coliziune_corp is
type state_type is (IDLE, READ_SEGMENT, CHECK_COLLISION, NEXT_SEGMENT);
signal state : state_type := IDLE;
signal check_index : integer range 0 to 99 := 0;
signal collision_detected : STD_LOGIC := '0';
signal segments_checked : integer range 0 to 100 := 0;

begin

process(clk, rst)
begin
    if rst = '1' then
        state <= IDLE;
        check_index <= 0;
        collision_detected <= '0';
        segments_checked <= 0;
    elsif rising_edge(clk) then
        case state is
            when IDLE =>
                check_index <= 0;
                segments_checked <= 0;
                collision_detected <= '0';
                if lungime > 1 then
                    state <= READ_SEGMENT;
                end if;
                
            when READ_SEGMENT =>
                -- Seteaza adresa si asteapta un clock pentru stabilizarea datelor
                rd_addr <= check_index;
                state <= CHECK_COLLISION;
                
            when CHECK_COLLISION =>
                -- Acum datele din RAM sunt stabile, verifica coliziunea
                if (unsigned(snake_x) <= unsigned(segment_x) + 19) and
                   (unsigned(snake_x) + 19 >= unsigned(segment_x)) and
                   (unsigned(snake_y) <= unsigned(segment_y) + 19) and
                   (unsigned(snake_y) + 19 >= unsigned(segment_y)) then
                    collision_detected <= '1';
                    state <= IDLE; -- Opreste verif daca gaseste coliziune
                else
                    state <= NEXT_SEGMENT;
                end if;
                
            when NEXT_SEGMENT =>
                segments_checked <= segments_checked + 1;
                if segments_checked >= lungime - 2 then -- Nu include capul
                    state <= IDLE;
                else
                    if check_index = 99 then
                        check_index <= 0;
                    else
                        check_index <= check_index + 1;
                    end if;
                    state <= READ_SEGMENT;
                end if;
        end case;
    end if;
end process;

rd_addr <= check_index;
collision <= collision_detected;
end Behavioral;
