-- snake_ram.vhd
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RAM is
    generic (MAX_LENGTH : integer := 100);
    Port (clk : in std_logic;
        wr_en : in std_logic;
        wr_addr : in integer range 0 to MAX_LENGTH-1;
        wr_data_x : in std_logic_vector(9 downto 0);
        wr_data_y : in std_logic_vector(8 downto 0);
        rd_addr : in integer range 0 to MAX_LENGTH-1;
        rd_data_x : out std_logic_vector(9 downto 0);
        rd_data_y : out std_logic_vector(8 downto 0));
end entity;

architecture Behavioral of RAM is
type ram_type_x is array (0 to MAX_LENGTH-1) of std_logic_vector(9 downto 0);
type ram_type_y is array (0 to MAX_LENGTH-1) of std_logic_vector(8 downto 0);

signal ram_x : ram_type_x := (others => (others => '0'));
signal ram_y : ram_type_y := (others => (others => '0'));
begin
process(clk)
    begin
        if rising_edge(clk) then
            if wr_en = '1' then
                ram_x(wr_addr) <= wr_data_x;
                ram_y(wr_addr) <= wr_data_y;
            end if;
        end if;
 end process;

rd_data_x <= ram_x(rd_addr);
rd_data_y <= ram_y(rd_addr);
end architecture;
