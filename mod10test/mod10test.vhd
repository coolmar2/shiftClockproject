library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity mod10test is
    Port ( clockin : in STD_LOGIC;
           ena    : in STD_LOGIC;
           resetn : in STD_LOGIC;
           Qout   : out STD_LOGIC_VECTOR(3 downto 0);
           done   : out STD_LOGIC);
end mod10test;

architecture Behavioral of mod10test is
    signal Reg : STD_LOGIC_VECTOR(3 downto 0) := "1010";
begin
    process(clockin, resetn)
    begin
        if resetn = '0' then
            Reg <= "1010";
        elsif rising_edge(clockin) then
            if ena = '1' then
                if Reg > "0000" then
                    Reg <= Reg - 1;
                else
                    done <= '1';
                    Reg <= "1010";
                end if;
            end if;
        end if;
    end process;

    Qout <= Reg;

end Behavioral;
