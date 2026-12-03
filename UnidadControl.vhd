--------------------------------------------------------------------
----------------------------------------------------------------------
-- Asignatura: Estructura de Computadores.
-- Fichero: UnidadControl.vhd
-- Descripción: Unidad de Control para el microprocesador RISC-V
-- Fichero: Práctica: 4. Ejercicio: 3b
----------------------------------------------------------------------
----------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
 
entity UnidadControl is port(
		Op : in  std_logic_vector (6 downto 0); -- OPCode de la instrucción
		Funct3 : in std_logic_vector(2 downto 0); -- Funct3 de la instrucción
		Funct7_5 : in std_logic; -- Bit 5 de Funct7_5 de la instrucción
		
		-- Señales para el PC
		Zero : in std_logic;
		PCSrc : out  std_logic;
		Jalr : out std_logic;
		
		-- Señales para la memoria
		ResultSrc : out std_logic_vector(1 downto 0);
		MemWrite : out std_logic;
		
		-- Señales para la ALU
		ALUControl : out std_logic_vector (2 downto 0);
		ALUSrc : out std_logic;
		
		ImmSrc : out std_logic_vector(1 downto 0);
		
		-- Señales para el GPR
		RegWrite : out std_logic
        );
end UnidadControl;
 
architecture behavior of UnidadControl is

	signal jump, branch : std_logic;
	signal ALUOp: std_logic_vector(1 downto 0);
	
begin

	process(all)
	begin
	
		case Op is
			when "0110011" =>
				ResultSrc <= "00";
				MemWrite <= '0';
				branch <= '0';
				PCSrc <= '0';
				ALUSrc <= '0';
				ImmSrc <= "00";
				RegWrite <= '1';
				jump <= '0';
				Jalr <= '0';
				case Funct3 is
					when "000" =>
						if Funct7_5 = '0' then
							ALUControl <= "000";
						else
							ALUControl <= "001";
						end if;
					when "100" =>
						if Funct7_5 = '0' then
							ALUControl <= "111";
						end if;
					when "110" =>
						if Funct7_5 = '0' then
							ALUControl <= "011";
						end if;
					when "111" =>
						if Funct7_5 = '0' then
							ALUControl <= "010";
						end if;
					when others =>
						if Funct7_5 = '0' then
							ALUControl <= "101";
						end if;
				end case;
			when "0000011" =>
				ResultSrc <= "01";
				MemWrite <= '0';
				branch <= '0';
				PCSrc <= '0';
				ALUControl <= "000";
				ALUSrc <= '1';
				ImmSrc <= "00";
				RegWrite <= '1';
				jump <= '0';
				Jalr <= '0';
			when "0010011" =>
				ResultSrc <= "00";
				MemWrite <= '0';
				branch <= '0';
				PCSrc <= '0';
				ALUSrc <= '1';
				ImmSrc <= "00";
				RegWrite <= '1';
				jump <= '0';
				Jalr <= '0';
				case Funct3 is
					when "000" =>
						ALUControl <= "000";
					when "100" =>
						ALUControl <= "111";
					when "110" =>
						ALUControl <= "011";
					when "111" =>
						ALUControl <= "010";
					when others =>
						ALUControl <= "101";
				end case;
			when "1100111" =>
				if Funct3 = "000" then
					ResultSrc <= "10";
					MemWrite <= '0';
					branch <= '0';
					PCSrc <= '0';
					ALUControl <= "000";
					ALUSrc <= '1';
					ImmSrc <= "00";
					RegWrite <= '1';
					jump <= '0';
					Jalr <= '1';
				end if;
			when "0100011" =>
				if Funct3 = "010" then
					MemWrite <= '1';
					branch <= '0';
					PCSrc <= '0';
					ALUControl <= "000";
					ALUSrc <= '1';
					ImmSrc <= "01";
					RegWrite <= '0';
					jump <= '0';
					Jalr <= '0';
				end if;
			when "1100011" =>
				if Funct3 = "000" then
					MemWrite <= '0';
					branch <= '1';
					PCSrc <= Zero;
					ALUControl <= "001";
					ALUSrc <= '0';
					ImmSrc <= "10";
					RegWrite <= '0';
					jump <= '0';
					Jalr <= '0';
				end if;
			when "0010111" =>
				ResultSrc <= "11";
				MemWrite <= '0';
				branch <= '0';
				PCSrc <= '0';
				RegWrite <= '1';
				jump <= '0';
				Jalr <= '0';
			when others =>
				ResultSrc <= "10";
				MemWrite <= '0';
				branch <= '0';
				PCSrc <= '1';
				ImmSrc <= "11";
				RegWrite <= '1';
				jump <= '1';
				Jalr <= '0';
		end case;
	end process;

end behavior;

