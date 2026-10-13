library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity logicadeselecciondeletras is
    port (
        sw          : in  std_logic_vector(2 downto 0); 
        morse_pattern : out std_logic_vector(3 downto 0); 
        length      : out std_logic_vector(2 downto 0)  
    );
end entity logicadeselecciondeletras;

architecture arch_logicadeselecciondeletras of logicadeselecciondeletras is
begin

    process (sw)
    begin
        case sw is
            when "000" => 
                morse_pattern <= "0100"; 
                length        <= "010";  
                
            when "001" => 
                morse_pattern <= "1000"; 
                length        <= "100";  
                
            when "010" => 
                morse_pattern <= "1010"; 
                length        <= "100";  
                
            when "011" => 
                morse_pattern <= "1000"; 
                length        <= "011";  
                
            when "100" => 
                morse_pattern <= "0000"; 
                length        <= "001"; 
                
            when "101" => 
                morse_pattern <= "0010"; 
                length        <= "100";  
                
            when "110" =>
                morse_pattern <= "1100"; 
                length        <= "011";  
                
            when "111" => 
                morse_pattern <= "0000"; 
                length        <= "100";  
                
            when others =>
                morse_pattern <= "0000";
                length        <= "000";
        end case;
    end process;

end architecture arch_logicadeselecciondeletras;