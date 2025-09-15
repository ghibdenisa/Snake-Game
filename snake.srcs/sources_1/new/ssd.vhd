library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ssd is
    Port (
        d0, d1, d2, d3 : in STD_LOGIC_VECTOR (3 downto 0);
        clk           : in STD_LOGIC;
        catod         : out STD_LOGIC_VECTOR (6 downto 0);
        anod          : out STD_LOGIC_VECTOR (3 downto 0)
    );
end ssd;

architecture Behavioral of ssd is
    signal cnt: std_logic_vector(15 downto 0) := (others => '0');
    signal hex_dcd: std_logic_vector(3 downto 0) := "0000"; 
begin
    -- Proces pentru incrementarea contorului de multiplexare
    process(clk)
    begin
        if rising_edge(clk) then
            cnt <= cnt + 1;
        end if;
    end process;
    
    -- Proces pentru activarea pe rând a anodurilor
    process(cnt)
    begin
        case cnt(13 downto 12) is
            when "00" => anod <= "0111";  -- Activ digit 3 (d3) - cel mai din st
            when "01" => anod <= "1011";  -- Activ digit 2 (d2)
            when "10" => anod <= "1101";  -- Activ digit 1 (d1)
            when "11" => anod <= "1110";  -- Activ digit 0 (d0) - cel mai din dr
            when others => anod <= "1111";
        end case;
    end process;
    
    -- Selecteaz? cifra coresp digitului activ
    process(cnt, d0, d1, d2, d3)
    begin
        case cnt(13 downto 12) is
            when "00" => hex_dcd <= d3;
            when "01" => hex_dcd <= d2;
            when "10" => hex_dcd <= d1;
            when "11" => hex_dcd <= d0;
            when others => hex_dcd <= "0000";
        end case;
    end process;
    
    -- Decodificator hex -> 7 segmente (catod activ pe 0)
    process(hex_dcd)
    begin
        case hex_dcd is
            when "0000" => catod <= "0000001"; -- 0
            when "0001" => catod <= "1001111"; -- 1
            when "0010" => catod <= "0010010"; -- 2
            when "0011" => catod <= "0000110"; -- 3
            when "0100" => catod <= "1001100"; -- 4
            when "0101" => catod <= "0100100"; -- 5
            when "0110" => catod <= "0100000"; -- 6
            when "0111" => catod <= "0001111"; -- 7
            when "1000" => catod <= "0000000"; -- 8
            when "1001" => catod <= "0000100"; -- 9
            when "1010" => catod <= "0001000"; -- A
            when "1011" => catod <= "1100000"; -- b
            when "1100" => catod <= "0110001"; -- C
            when "1101" => catod <= "1000010"; -- d
            when "1110" => catod <= "0110000"; -- E
            when others => catod <= "0111000"; -- F
        end case;
    end process;
    
end Behavioral;