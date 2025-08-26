library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity negacion is
    Port ( btn : in STD_LOGIC_VECTOR (2 downto 0);  
           DatoInA : in STD_LOGIC_VECTOR (3 downto 0);  
           DatoInB : in STD_LOGIC_VECTOR (3 downto 0);  
           DatoInC : in STD_LOGIC_VECTOR (3 downto 0);  
           DatoInD : in STD_LOGIC_VECTOR (3 downto 0);  
           anodo : out STD_LOGIC_VECTOR (3 downto 0));
end negacion;

architecture Behavioral of negacion is
begin
process (btn, DatoInA, DatoInB, DatoInC, DatoInD)
begin
   
    anodo <= "1111";
    
    case btn is
        when "001" =>  
            anodo <= "1110";  
            
        when "010" =>   
            if (DatoInD /= "0000" or DatoInC /= "0000" or DatoInB /= "0000") then
                anodo <= "1101";  
            end if;
            
        when "011" =>  
            if (DatoInD /= "0000" or DatoInC /= "0000") then
                anodo <= "1011";  
            end if;
            
        when "100" =>  
            if (DatoInD /= "0000") then
                anodo <= "0111"; 
            end if;
            
        when others =>
            anodo <= "1111"; 
    end case;
end process;
end Behavioral;