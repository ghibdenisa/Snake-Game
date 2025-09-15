----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/06/2025 04:40:29 PM
-- Design Name: 
-- Module Name: sync_generator - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity sync_generator is
    Port ( clk1,rst : in STD_LOGIC;
           snake_x, apple_x: in STD_LOGIC_VECTOR(9 downto 0);
           snake_y, apple_y: in STD_LOGIC_VECTOR(8 downto 0);
           segment_x: in STD_LOGIC_VECTOR(9 downto 0);
           segment_y: in STD_LOGIC_VECTOR(8 downto 0);
           lungime : in integer range 1 to 100;
           rd_addr : out integer range 0 to 99;
           v_pos,h_pos : out STD_LOGIC;
           h_sync, v_sync: out STD_LOGIC;
           rout, gout, bout:out std_logic_vector(3 downto 0));
end sync_generator;

architecture Behavioral of sync_generator is

component div_f is
    Port ( clk_in,rst : in STD_LOGIC;
           clk_out : out STD_LOGIC);
end component div_f;

signal clk:std_logic;

constant HD: integer:=640;
constant HFP: integer:=16 ;
constant HBP: integer:=48 ;
constant HSP: integer:=36 ;

constant VD: integer:=480; 
constant VFP: integer:=10 ;
constant VBP: integer:=33 ;
constant VSP: integer:=2  ; 

constant H_MAX : integer := HD+HFP+HBP+HSP;
constant V_MAX : integer := VD+VFP+VSP+VBP;
signal h_count : integer := 0;
signal v_count : integer := 0;
 
signal pixel_x : integer range 0 to 639 := 0;
signal pixel_y : integer range 0 to 479 := 0; 
 
signal body_scan_addr : integer range 0 to 99 := 0;
signal body_scan_active : STD_LOGIC := '0';
signal current_pixel_is_body : STD_LOGIC := '0';
signal scan_complete : STD_LOGIC := '0';

type scan_state_t is (IDLE, SCANNING, DONE);
signal scan_state : scan_state_t := IDLE;

begin

mapa: div_f port map(clk_in=>clk1,rst=>rst,clk_out=>clk);

    process(clk, rst)
    begin
        if rst='1'then
            h_count<=0;
           
            
        elsif rising_edge(clk) then
            if h_count=H_MAX then
                h_count<=0;
            else
                h_count <= h_count + 1;
               end if;
        end if;
end process;
               
               
process(clk, rst)
    begin
        if rst='1'then
           v_count<=0;
            
        elsif rising_edge(clk) then
            if h_count=H_MAX then
                if v_count=V_MAX then
                    v_count<=0;
            else
                v_count<=v_count + 1;
                end if;
            end if;
        end if;
end process;

process(clk)
    begin
        if rst = '1' then
            H_sync <= '1';
        elsif rising_edge(clk) then
            if h_count <= (HD + HFP) or h_count >= (HD + HFP + HSP) then
                H_sync <= '1';
            else
                H_sync <= '0';
            end if;
        end if;
    end process;
    
process(clk)
    begin
        if rst = '1' then
            V_sync <= '1';
        elsif rising_edge(clk) then
            if v_count <= (VD + VFP) or v_count >= (VD + VFP + VSP) then
                V_sync <= '1';
            else
                V_sync <= '0';
            end if;
        end if;
end process;

--pixel curent 
process(clk)
begin
    if rising_edge(clk) then
        if h_count < HD and v_count < VD then
            pixel_x <= h_count;
            pixel_y <= v_count;
        end if;
    end if;
end process;

-- citesc doar segmentul curent din RAM si îl compar cu pixelul curent
process(clk, rst)
begin
    if rst = '1' then
        body_scan_addr <= 0;
    elsif rising_edge(clk) then
        if body_scan_addr < lungime - 2 then -- nu include capul
            body_scan_addr <= body_scan_addr + 1;
        else
            body_scan_addr <= 0;
        end if;
    end if;
end process;

rd_addr <= body_scan_addr;

-- Verif pixelul curent se suprapune cu segmentul curent din RAM
process(clk)
begin
    if rising_edge(clk) then
        if (pixel_x >= to_integer(unsigned(segment_x)) and 
            pixel_x < to_integer(unsigned(segment_x)) + 20 and
            pixel_y >= to_integer(unsigned(segment_y)) and 
            pixel_y < to_integer(unsigned(segment_y)) + 20) then
            current_pixel_is_body <= '1';
        else
            current_pixel_is_body <= '0';
        end if;
    end if;
end process;

process(clk)
    begin
        if rising_edge(clk) then
            if h_count <= HD and v_count <= VD then
            --mar
            if (pixel_x >= to_integer(unsigned(apple_x)) and 
                pixel_x < to_integer(unsigned(apple_x)) + 20 and
                pixel_y >= to_integer(unsigned(apple_y)) and 
                pixel_y < to_integer(unsigned(apple_y)) + 20) then
                  
                rout <= "1111"; 
                gout <= "0000"; 
                bout <= "0000";
                
            --cap snake
            elsif (pixel_x >= to_integer(unsigned(snake_x)) and pixel_x < to_integer(unsigned(snake_x)) + 20 and
                     pixel_y >= to_integer(unsigned(snake_y)) and pixel_y < to_integer(unsigned(snake_y)) + 20) then
            
                rout <= "0000";
                gout <= "1111";
                bout <= "0000";
            
            --corp snake (verde inchis)
--            elsif current_pixel_is_body = '1' and lungime > 1 then
--                 rout <= "0000"; 
--                 gout <= "1010"; 
--                 bout <= "0000";
                 
            --fundal
            else
                rout <= "0000";
                gout <= "0000";
                bout <= "0000";
            end if;
            end if;
        end if;
end process;
end Behavioral;