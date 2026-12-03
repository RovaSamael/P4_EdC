---------------------------------------------------------------------
----------------------------------------------------------------------
-- Asignatura: Estructura de Computadores. GII. 2� curso.
-- Fichero: RegsRISCV.vhd
-- Descripci�n: Banco completo de registros del microprocesador RISC-V
-- Fichero de apoyo para: Pr�ctica: 2. Ejercicio: 1
----------------------------------------------------------------------
----------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity RegsRISCV is
	port (
		Clk : in std_logic; -- Reloj
		NRst : in std_logic; -- Reset as�ncrono a nivel bajo
		A1 : in unsigned(4 downto 0); -- Direcci�n para el puerto RD1
		RD1 : out signed(31 downto 0); -- Dato del puerto RD1
		A2 : in unsigned(4 downto 0); -- Direcci�n para el puerto RD2
		RD2 : out signed(31 downto 0); -- Dato del puerto RD2
		A3 : in unsigned(4 downto 0); -- Direcci�n para el puerto WD3
		WD3 : in signed(31 downto 0); -- Dato de entrada WD3
		WE3 : in std_logic -- Habilitaci�n del banco de registros
	);
end RegsRISCV;

architecture Practica of RegsRISCV is

	-- Tipo para almacenar los registros
	type regs_t is array (0 to 31) of signed(31 downto 0);

	-- Esta es la se�al que contiene los registros. El acceso es de la  siguiente manera: regs(i) acceso al registro i, donde i es  un entero. 
	-- Para convertir del tipo unsigned a entero se  hace de la siguiente manera: to_integer(us), donde us es un elemento de tipo unsigned

	signal regs : regs_t;

begin  -- PRACTICA

	process(all)
	begin
		if NRst = '0' then
			regs <= (others => (others => '0'));
		elsif rising_edge(Clk) then
			if WE3 = '1' and to_integer(A3) /= 0 then
				regs(to_integer(A3)) <= WD3;
			end if;
		end if;
	end process;

	process(all)
	begin
		if to_integer(A1) = 0 then
			RD1 <= (others => '0');
		else
			RD1 <= regs(to_integer(A1));
		end if;
	end process;

	process(all)
	begin
		if to_integer(A2) = 0 then
			RD2 <= (others => '0');
		else
			RD2 <= regs(to_integer(A2));
		end if;
	end process;

end Practica;
