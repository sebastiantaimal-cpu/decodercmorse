library ieee;
use ieee.std_logic_1164.all;

entity registrodecorrimiento is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic; 
        load      : in  std_logic; 
        enable    : in  std_logic; 
        data_in   : in  std_logic_vector(3 downto 0); 
        shift_out : out std_logic  
    );
end entity registrodecorrimiento;

architecture arq_registro of registrodecorrimiento is
    signal registro_interno : std_logic_vector(3 downto 0);
begin

    process (clk, reset)
    begin
        if (reset = '0') then
            registro_interno <= (others => '0');
        elsif rising_edge(clk) then
            if (load = '1') then
                registro_interno <= data_in; 
            elsif (enable = '1') then
                registro_interno <= registro_interno(2 downto 0) & '0'; 
            end if;
        end if;
    end process;

    shift_out <= registro_interno(3);

end architecture arq_registro;