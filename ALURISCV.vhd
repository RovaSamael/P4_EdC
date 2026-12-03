----------------------------------------------------------------------------------
----------------------------------------------------------------------------------
-- Asignatura: Estructura de Computadores. GII. 2� curso.
-- Fichero: ALURISCV.vhd
-- Descripci�n: ALU del microprocesador RISC-V
-- Fichero de apoyo para: Pr�ctica: 2. Ejercicio: 2
----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity ALURISCV is
	port(
   		Op1 : in signed(31 downto 0);
		Op2 : in signed(31 downto 0);
		ALUControl : in std_logic_vector (2 downto 0);
		Res : out signed(31 downto 0);
		Z : out std_logic
		);
end ALURISCV;

architecture Practica of ALURISCV is
    signal res_aux : signed(31 downto 0);
begin

    process(all)
    begin
        case ALUControl is
            when "000" =>
                res_aux <= Op1 + Op2;

            when "001" =>
                res_aux <= Op1 - Op2;

            when "010" =>
                res_aux <= Op1 AND Op2;

            when "011" =>
                res_aux <= Op1 OR Op2;

            when "100" =>
				null;
            when "101" =>
            	if Op1 < Op2 then
        			res_aux <= (0 => '1', others => '0');
    			else
        			res_aux <= (others => '0');
    			end if;
            when "110" =>
                null;
            when others =>
                res_aux <= Op1 XOR Op2;
        end case;
    end process;

    Res <= res_aux;

    Z <= '1' when res_aux = x"00000000" else '0';

end Practica;
