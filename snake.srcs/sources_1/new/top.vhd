----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.05.2025 11:01:36
-- Design Name: 
-- Module Name: top - Behavioral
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


entity top is
Port (
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;
        btn_up    : in  STD_LOGIC;
        btn_down  : in  STD_LOGIC;
        btn_left  : in  STD_LOGIC;
        btn_right : in  STD_LOGIC;

        h_sync    : out STD_LOGIC;
        v_sync    : out STD_LOGIC;
        R, G, B   : out STD_LOGIC_VECTOR(3 downto 0);
        anod      : out STD_LOGIC_VECTOR(3 downto 0);
        catod     : out STD_LOGIC_VECTOR(6 downto 0)
    );
end top;

architecture Behavioral of top is
signal game_clk: std_logic;
signal snake_x: STD_LOGIC_VECTOR(9 downto 0):= (others => '0');
signal snake_y: STD_LOGIC_VECTOR(8 downto 0):= (others => '0');

type direction_type is (dir_up, dir_down, dir_left, dir_right);
signal current_direction: direction_type := dir_right;

signal apple_x: STD_LOGIC_VECTOR(9 downto 0):= (others => '0');
signal apple_y: STD_LOGIC_VECTOR(8 downto 0):= (others => '0');

signal up_en, down_en, left_en, right_en: STD_LOGIC;
signal eaten: STD_LOGIC;
signal cnt: std_logic_vector(15 downto 0);
signal lungime: integer range 1 to 100 := 1;
signal col_margini, col_corp, game_over: STD_LOGIC :='0';

signal ram_wr_addr: integer range 0 to 99 := 0;
signal rd_addr_collision : integer range 0 to 99;
signal rd_addr_display : integer range 0 to 99;
signal ram_arbiter_counter : integer range 0 to 3 := 0;
signal ram_addr_mux : integer range 0 to 99;
signal segment_x: std_logic_vector(9 downto 0);
signal segment_y: std_logic_vector(8 downto 0);

signal game_active : STD_LOGIC := '1';
signal reset_game : STD_LOGIC := '0';

signal pixel_x_conn : integer range 0 to 639;
signal pixel_y_conn : integer range 0 to 479; 
signal pixel_valid_conn : STD_LOGIC;
signal is_body_pixel_conn : STD_LOGIC;
    
component sync_generator is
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
end component;

component mpg is
    Port ( btn, clk : in STD_LOGIC;
           en : out STD_LOGIC);
end component;

component coliziune_mar is
    Port ( snake_x, apple_x : in STD_LOGIC_VECTOR (9 downto 0);
           snake_y, apple_y : in STD_LOGIC_VECTOR (8 downto 0);
           eaten : out STD_LOGIC);
end component;

component random_generator is
    Port ( clk, rst, eaten : in STD_LOGIC;
           apple_x : out STD_LOGIC_VECTOR (9 downto 0);
           apple_y : out STD_LOGIC_VECTOR (8 downto 0));
end component;

component numarator is
    Port ( clk, rst, eaten : in STD_LOGIC;
           count : out STD_LOGIC_VECTOR (15 downto 0));
end component;

component ssd is
    Port ( d0, d1, d2, d3 : in STD_LOGIC_VECTOR (3 downto 0);
           clk : in STD_LOGIC;
           catod : out STD_LOGIC_VECTOR (6 downto 0);
           anod : out STD_LOGIC_VECTOR (3 downto 0));
end component;

component RAM is
    generic (MAX_LENGTH : integer := 100);
    Port (clk : in std_logic;
        wr_en : in std_logic;
        wr_addr : in integer range 0 to MAX_LENGTH-1;
        wr_data_x : in std_logic_vector(9 downto 0);
        wr_data_y : in std_logic_vector(8 downto 0);
        rd_addr : in integer range 0 to MAX_LENGTH-1;
        rd_data_x : out std_logic_vector(9 downto 0);
        rd_data_y : out std_logic_vector(8 downto 0));
end component;

component crestere_snake is
  Port (clk: in std_logic;
        rst: in std_logic;
        eaten: in std_logic;
        l: out integer range 1 to 100);
end component;

component div is
    Port(clk_in: in  std_logic;
         rst: in  std_logic;  
         clk_out: out std_logic);
end component;

component coliziune_margini is
    Port ( snake_x : in STD_LOGIC_VECTOR (9 downto 0);
           snake_y : in STD_LOGIC_VECTOR (8 downto 0);
           col : out STD_LOGIC);
end component;

component fsm is
    Port (clk, rst : in STD_LOGIC;
          col_margini : in STD_LOGIC;
          col_corp : in STD_LOGIC;
          game_over: out STD_LOGIC);
end component;

component coliziune_corp is
  Port (clk, rst : in STD_LOGIC;
        snake_x : in STD_LOGIC_VECTOR (9 downto 0);
        snake_y : in STD_LOGIC_VECTOR (8 downto 0);
        rd_addr : out integer range 0 to 99;
        segment_x : in STD_LOGIC_VECTOR (9 downto 0);
        segment_y : in STD_LOGIC_VECTOR (8 downto 0);
        lungime : in integer range 1 to 100;
        collision : out STD_LOGIC );
end component;


begin

sync_gen: sync_generator port map (clk1=>clk, rst=>rst, snake_x=>snake_x, apple_x=>apple_x, snake_y=>snake_y, apple_y=>apple_y, segment_x=>segment_x, segment_y=>segment_y, lungime=>lungime, rd_addr=>rd_addr_display, v_pos=>open, h_pos=>open, h_sync=>h_sync, v_sync=>v_sync, rout=>r, gout=>g, bout=>b);
mpg_up: mpg port map (btn=>btn_up, clk=>clk, en=>up_en);
mpg_down: mpg port map (btn=>btn_down, clk=>clk, en=>down_en);
mpg_left: mpg port map (btn=>btn_left, clk=>clk, en=>left_en);
mpg_right: mpg port map (btn=>btn_right, clk=>clk, en=>right_en);
col_mar: coliziune_mar port map (snake_x=>snake_x, apple_x=>apple_x, snake_y=>snake_y, apple_y=>apple_y, eaten=>eaten);
mar_gen: random_generator port map(clk => clk, rst => rst, eaten=>eaten, apple_x => apple_x, apple_y => apple_y);
nr_mere: numarator port map (clk=>clk, rst=>rst, eaten=>eaten, count=>cnt);
afis: ssd port map (d0=>cnt(3 downto 0), d1=>cnt(7 downto 4), d2=>cnt(11 downto 8), d3=>cnt(15 downto 12), clk=>clk, anod=>anod, catod=>catod);
marire: crestere_snake port map (clk=>clk, rst=>rst, eaten=>eaten, l=>lungime);
memorie_ram: RAM port map (clk=>clk, wr_en=>'1', wr_addr=>ram_wr_addr, wr_data_x=>snake_x, wr_data_y=>snake_y, rd_addr=>ram_addr_mux, rd_data_x=>segment_x, rd_data_y=>segment_y);
div_frecv: div port map (clk_in=>clk, rst=>rst, clk_out=>game_clk);
col_marg: coliziune_margini port map (snake_x=>snake_x, snake_y=>snake_y, col=>col_margini);
game_state: fsm port map (clk=>clk, rst=>rst, col_margini=>col_margini, col_corp=>col_corp, game_over=>game_over);
col_corp_instantiere: coliziune_corp port map (clk=>clk, rst=>rst, snake_x=>snake_x, snake_y=>snake_y, lungime=>lungime, rd_addr=>rd_addr_collision, segment_x=>segment_x, segment_y=>segment_y, collision=>col_corp);

reset_game <= rst or game_over;
game_active <= '1';

process(clk, rst)
begin
    if rst = '1' then
        current_direction <= dir_right;
    elsif rising_edge(clk) then
        if game_active = '1' then
            -- Schimba directia doar daca nu e opusa directiei curente
            if up_en = '1' and current_direction /= dir_down then
                current_direction <= dir_up;
            elsif down_en = '1' and current_direction /= dir_up then
                current_direction <= dir_down;
            elsif left_en = '1' and current_direction /= dir_right then
                current_direction <= dir_left;
            elsif right_en = '1' and current_direction /= dir_left then
                current_direction <= dir_right;
            end if;
        end if;
    end if;
end process;


-- Înlocuie?te procesul de mi?care din top.vhd cu aceast? versiune corectat?:

process(game_clk, rst)
variable next_x: unsigned(9 downto 0);
variable next_y: unsigned(8 downto 0);
begin
    if rst = '1' then
        -- Pozi?iile ini?iale s? fie multipli de 20 ?i în limitele ecranului
        snake_x <= std_logic_vector(to_unsigned(320, 10)); -- centrul pe X (320 este multiplu de 20)
        snake_y <= std_logic_vector(to_unsigned(240, 9));  -- centrul pe Y (240 este multiplu de 20)
        ram_wr_addr <= 0;
    elsif rising_edge(game_clk) then
        if game_active = '1' then
            -- Calculeaza pozitia urmatoare pe baza directiei curente
            next_x := unsigned(snake_x);
            next_y := unsigned(snake_y);
            
            case current_direction is
                when DIR_UP =>
                    -- Verific? dac? nu ie?im din ecran (limita de sus)
                    if next_y >= 20 then
                        next_y := next_y - 20;
                    else
                        -- Opre?te mi?carea sau aplic? wrapping
                        next_y := to_unsigned(460, 9); -- wrapping la partea de jos
                    end if;
                    
                when DIR_DOWN =>
                    -- Verific? dac? nu ie?im din ecran (limita de jos: 480-20=460)
                    if next_y <= 460 then
                        next_y := next_y + 20;
                    else
                        -- Opre?te mi?carea sau aplic? wrapping  
                        next_y := to_unsigned(0, 9); -- wrapping la partea de sus
                    end if;
                    
                when DIR_LEFT =>
                    -- Verific? dac? nu ie?im din ecran (limita din stânga)
                    if next_x >= 20 then
                        next_x := next_x - 20;
                    else
                        -- Opre?te mi?carea sau aplic? wrapping
                        next_x := to_unsigned(620, 10); -- wrapping la partea dreapt?
                    end if;
                    
                when DIR_RIGHT =>
                    -- Verific? dac? nu ie?im din ecran (limita din dreapta: 640-20=620)
                    if next_x <= 620 then
                        next_x := next_x + 20;
                    else
                        -- Opre?te mi?carea sau aplic? wrapping
                        next_x := to_unsigned(0, 10); -- wrapping la partea stâng?
                    end if;
            end case;
            
            -- Aplica noua pozitie
            snake_x <= std_logic_vector(next_x);
            snake_y <= std_logic_vector(next_y);
            
            -- Actualizeaza pointer-ul de scriere in RAM
            if ram_wr_addr = 99 then
                ram_wr_addr <= 0;
            else
                ram_wr_addr <= ram_wr_addr + 1;
            end if;
        end if;
    end if;
end process;

process(clk, rst)
begin
    if rst = '1' then
        ram_arbiter_counter <= 0;
        ram_addr_mux <= 0;
    elsif rising_edge(clk) then
        case ram_arbiter_counter is
            when 0 => 
                -- Citire pentru display
                ram_addr_mux <= rd_addr_display;
                ram_arbiter_counter <= 1;
            when 1 =>
                -- Timp pentru stabilizarea datelor
                ram_arbiter_counter <= 2;
            when 2 =>
                -- Citire pentru coliziune
                ram_addr_mux <= rd_addr_collision;
                ram_arbiter_counter <= 3;
            when 3 =>
                -- Timp pentru stabilizarea datelor
                ram_arbiter_counter <= 0;
        end case;
    end if;
end process;
end Behavioral;