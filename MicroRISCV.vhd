----------------------------------------------------------------------
----------------------------------------------------------------------
-- Asignatura: Estructura de Computadores.
-- Fichero: MicroRISCV.vhd
-- Descripción: Diseño del microprocesador RISC-V
-- Fichero de apoyo para: Práctica: 4. Ejercicio: 4
----------------------------------------------------------------------
----------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity MicroRISCV is	port (
	Clk : in std_logic; -- Reloj
	NRst : in std_logic; -- Reset activo a nivel bajo
	MemProgAddr : out unsigned(31 downto 0); -- Dirección para la memoria de programa
	MemProgData : in unsigned(31 downto 0); -- Código de operación
	MemDataAddr : out unsigned(31 downto 0); -- Dirección para la memoria de datos
	MemDataDataRead : in signed(31 downto 0); -- Dato a leer en la memoria de datos
	MemDataDataWrite : out signed(31 downto 0); -- Dato a guardar en la memoria de datos
	MemDataWE : out std_logic
	);
end MicroRISCV;
 
architecture Practica4 OF MicroRISCV is
 
	signal Instr_Sig : signed(31 downto 0);
	signal Instr_Slv : std_logic_vector(31 downto 0);
	
	component ALURISCV is
		port(
			Op1 : in signed(31 downto 0);
			Op2 : in signed(31 downto 0);
			ALUControl : in std_logic_vector (2 downto 0);
			Res : out signed(31 downto 0);
			Z : out std_logic
		);
	end component;

	component RegsRISCV is
		port (
			Clk : in std_logic;
			NRst : in std_logic;
			A1 : in unsigned(4 downto 0);
			RD1 : out signed(31 downto 0);
			A2 : in unsigned(4 downto 0);
			RD2 : out signed(31 downto 0);
			A3 : in unsigned(4 downto 0);
			WD3 : in signed(31 downto 0);
			WE3 : in std_logic
		);
	end component;

	component UnidadControl is
		port(
			Op : in  std_logic_vector (6 downto 0);
			Funct3 : in std_logic_vector(2 downto 0);
			Funct7_5 : in std_logic;
			Zero : in std_logic;
			PCSrc : out  std_logic;
			Jalr : out std_logic;
			ResultSrc : out std_logic_vector(1 downto 0);
			MemWrite : out std_logic;
			ALUControl : out std_logic_vector (2 downto 0);
			ALUSrc : out std_logic;
			ImmSrc : out std_logic_vector(1 downto 0);
			RegWrite : out std_logic
    	);
	end component;

	component ExtSignoRISCV is
		port (
			Instr_Sig : in  signed(31 downto 0);
			ImmSrc    : in  std_logic_vector(1 downto 0);
			ExtSigno  : out signed(31 downto 0)
		);
	end component;

begin

	Instr_Slv <= std_logic_vector(MemProgData);
	Instr_Sig <= signed(MemProgData);
	Z_sig: std_logic;
	ext_sig: signed(31 downto 0);
	
	ALU: ALURISCV port map (
		Op1 => 
		Op2 =>
		ALUControl =>
		Res => 
		Z => Z_sig
	);
	
	GPR: RegsRISCV port map (
		Clk => Clk,
		NRst => NRst,
		A1 => ,
		RD1 => ,
		A2 => ,
		RD2 => ,
		A3 => ,
		WD3 => ,
		WE3 => 
	);

	UC: UnidadControl port map (
		Op => ,
		Funct3 => ,
		Funct7_5 => ,
		Zero => Z_sig,
		PCSrc => ,
		Jalr => ,
		ResultSrc => ,
		MemWrite => ,
		ALUControl => ,
		ALUSrc => ,
		ImmSrc => ,
		RegWrite => 
	);

	ES: ExtSignoRISCV port map(
		Instr_Sig => ,
		ImmSrc => ,
		ExtSigno => ext_sig
	);
	
	-- Diseño del MUX para la entrada ALUB
	
	
	-- Diseño del MUX para la entrada WD3
	
		
	-- Señales para el salto incondicional
	
	
	-- Señales de acceso a la memoria de datos
	
	
	-- Diseño de la ruta del PC
	
	

end Practica4;