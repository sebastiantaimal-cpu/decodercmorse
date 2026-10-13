library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contadordelongitud is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic; 
        load      : in  std_logic; 
        enable    : in  std_logic; 
        length_in : in  std_logic_vector(2 downto 0); 
        is_zero   : out std_logic  
    );
end entity contadordelongitud;

architecture arq_contador of contadordelongitud is
    signal cuenta : unsigned(2 downto 0);
begin

    process (clk, reset)
    begin
        if (reset = '0') then
            cuenta <= (others => '0');
        elsif rising_edge(clk) then
            if (load = '1') then
                cuenta <= unsigned(length_in); 
            elsif (enable = '1' and cuenta > 0) then
                cuenta <= cuenta - 1; 
            end if;
        end if;
    end process;

    is_zero <= '1' when cuenta = 0 else '0';

end architecture arq_contador;