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
 
	signal PC: unsigned(31 downto 0);
	signal PCTarget_sig: unsigned(31 downto 0); 
	signal Instr_Sig : signed(31 downto 0);
	signal Instr_Slv : std_logic_vector(31 downto 0);
	signal ext_sig: signed(31 downto 0);
	signal rd1_sig: signed(31 downto 0);
	signal rd2_sig: signed(31 downto 0);
	signal mux_ALUB_sig: signed(31 downto 0);
	signal ALUControl_sig: std_logic_vector (2 downto 0);
	signal ALURes_sig: signed(31 downto 0);
	signal Z_sig: std_logic;
	signal ImmSrc_sig: std_logic_vector(1 downto 0);
	signal mux_WD3_sig: signed(31 downto 0);
	signal RegWrite_sig: std_logic;
	signal PCSrc_sig: std_logic;
	signal Jalr_sig: std_logic;
	signal ResultSrc_sig: std_logic(1 downto 0);
	signal MemWrite_sig: std_logic;
	signal ALUSrc_sig: std_logic;
	signal MemOut_sig: signed(31 downto 0); -- Cable porsiaca
	signal auipc_res_sig: signed(31 downto 0);
	signal pc_plus_4_sig: signed(31 downto 0);
	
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
	
	ALU: ALURISCV port map (
		Op1 => rd1_sig,
		Op2 => mux_ALUB_sig,
		ALUControl => ALUControl_sig,
		Res => ALURes_sig,
		Z => Z_sig
	);
	
	GPR: RegsRISCV port map (
		Clk => Clk,
		NRst => NRst,
		A1 => Instr_Slv(19 downto 15),
		RD1 => rd1_sig,
		A2 => Instr_Slv(24 downto 20),
		RD2 => rd2_sig,
		A3 => Instr_Slv(11 downto 7),
		WD3 => mux_WD3_sig,
		WE3 => RegWrite_sig
	);

	UC: UnidadControl port map (
		Op => Instr_Slv(6 downto 0),
		Funct3 => Instr_Slv(14 downto 12),
		Funct7_5 => Instr_Slv(30),
		Zero => Z_sig,
		PCSrc => PCSrc_sig,
		Jalr => Jalr_sig,
		ResultSrc => ResultSrc_sig,
		MemWrite => MemWrite_sig,
		ALUControl => ALUControl_sig,
		ALUSrc => ALUSrc_sig,
		ImmSrc => ImmSrc_sig,
		RegWrite => RegWrite_sig
	);

	ES: ExtSignoRISCV port map(
		Instr_Sig => Instr_Sig,
		ImmSrc => ImmSrc_sig,
		ExtSigno => ext_sig
	);
	
	-- Diseño del MUX para la entrada ALUB
	process(all)
	begin
		if ALUSrc_sig = '0' then
			mux_ALUB_sig <= rd2_sig;
		else
			mux_ALUB_sig <= ext_sig;
	end process;
	
	-- Diseño del MUX para la entrada WD3
	process(all)
	begin
		case ImmSrc_sig is
			when "00" =>
				mux_WD3_sig <= ALURes_sig;
			when "01" =>
				mux_WD3_sig <= MemOut_sig;
			when "10" =>
				mux_WD3_sig <= pc_plus_4_sig;
			when others =>
				mux_WD3_sig <= auipc_res_sig;
	end process;
	
	-- Salto incondicional
	PcTarget <= unsigned() salto inc
	
	-- Señales de acceso a la memoria de datos
	MemDataAddr unsigned(ALUC);
	MemDataWE <= MemWrite;
	
	-- Diseño de la ruta del PC
	process(all)
	begin
		if NRst = "1" then
			PC <= (others <= '0');
		else
			if PCSrc_sig = '' then
				PC <= PCTarget_sig;
			else
				PC <= unsigned(pc_plus_4_sig);
	end process;
	
	--Diseño de PC + 4
	pc_plus_4_sig <= PC + 4;
	
end Practica4;