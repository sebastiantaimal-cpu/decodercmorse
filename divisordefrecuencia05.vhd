library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisordefrecuencia05 is
    port (
        clk     : in  std_logic; 
        reset   : in  std_logic; 
        clk_out : out std_logic  
    );
end entity divisordefrecuencia05;

architecture arq_divisor of divisordefrecuencia05 is

    constant CUENTA_MAX : integer := 24999999;
    
    signal cuenta_reg : integer range 0 to CUENTA_MAX := 0;
    signal clk_reg    : std_logic := '0';

begin

    process (clk, reset)
    begin
        if (reset = '0') then
            cuenta_reg <= 0;
            clk_reg    <= '0';
        elsif rising_edge(clk) then
            if (cuenta_reg = CUENTA_MAX) then
                cuenta_reg <= 0;
                clk_reg    <= not clk_reg; 
            else
                cuenta_reg <= cuenta_reg + 1;
            end if;
        end if;
    end process;

    clk_out <= clk_reg;

end architecture arq_divisor;