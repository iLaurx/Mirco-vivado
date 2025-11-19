----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 03:05:25
-- Design Name: 
-- Module Name: microprocesador_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity microprocesador_tb is
end entity;

architecture sim of microprocesador_tb is
  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal dbg_pc : std_logic_vector(5 downto 0);
  signal dbg_r0 : std_logic_vector(7 downto 0);

  -- InstrMem load signals (connected to top via shared signals in top-level? We didn't expose them in top; so to load we will access IMEM via hierarchical reference is not portable.
  -- Instead, we'll instantiate InstrMem here and PC and other modules same as top but with connections to load lines. To avoid hierarchical refs, we'll instantiate the same interconnection below (a re-instantiation of top but with load interface).
  
  -- For simplicity we'll instantiate InstrMem separately and then drive PC/other modules same as top; hence we will instantiate the top-level microprocesador but also expose the IMEM load via a separate signal (simpler approach: modify top to expose im_load signals - but here we'll instantiate components at TB-level).
  
  -- Signals to wire components (mirror of top-level)
  signal pc_addr    : std_logic_vector(5 downto 0);
  signal instr      : std_logic_vector(15 downto 0);
  signal im_load_en : std_logic := '0';
  signal im_load_addr : std_logic_vector(5 downto 0) := (others=>'0');
  signal im_load_data : std_logic_vector(15 downto 0) := (others=>'0');

  -- control signals
  signal rd_wen    : std_logic;
  signal alu_sel   : std_logic_vector(3 downto 0);
  signal use_imm   : std_logic;
  signal pc_load   : std_logic;
  signal pc_inc    : std_logic := '1';
  signal mem_we    : std_logic;

  -- register file wires
  signal rs_idx, rt_idx, rd_idx : std_logic_vector(2 downto 0);
  signal rs_data, rt_data, rd_in : std_logic_vector(7 downto 0);

  -- ALU wires
  signal alu_result : std_logic_vector(7 downto 0);
  signal alu_carry, alu_zero, alu_ovf : std_logic;

  -- RAM wires
  signal ram_addr : std_logic_vector(5 downto 0);
  signal ram_dout : std_logic_vector(7 downto 0);

begin

  -- Clock
  clk_proc: process begin clk <= '0'; wait for 5 ns; clk <= '1'; wait for 5 ns; end process;

  -- Instantiate components and wire them (same as top but with access to loading instr memory)
  PC_inst: entity work.PC port map(clk=>clk, rst=>rst, pc_in=>instr(5 downto 0), pc_ld=>pc_load, pc_inc=>pc_inc, pc_out=>pc_addr);

  IMEM: entity work.InstrMem port map(clk=>clk, addr=>pc_addr, dout=>instr, load_en=>im_load_en, load_addr=>im_load_addr, load_data=>im_load_data);

  CU: entity work.ControlUnit port map(opcode=>instr(15 downto 12), zero_in=>alu_zero, rd_wen=>rd_wen, alu_sel=>alu_sel, use_imm=>use_imm, pc_load=>pc_load, pc_inc=>pc_inc, mem_we=>mem_we);

  rs_idx <= instr(8 downto 6);
  rt_idx <= instr(8 downto 6);
  rd_idx <= instr(11 downto 9);

  RF: entity work.RegisterFile port map(clk=>clk, rst=>rst, rs_idx=>rs_idx, rt_idx=>rt_idx, rd_idx=>rd_idx, rd_wen=>rd_wen, rd_data=>alu_result, rs_data=>rs_data, rt_data=>rt_data);

  ALU_inst: entity work.ALU port map(A=>rd_in, B=>rs_data, ALUop=>alu_sel, Imm=>instr(5 downto 0), Result=>alu_result, Carry=>alu_carry, Zero=>alu_zero, Overflow=>alu_ovf);

  rd_in <= rs_data;

  ram_addr <= alu_result(5 downto 0);
  DataRAM: entity work.RAM port map(clk=>clk, addr=>ram_addr, din=>rs_data, we=>mem_we, dout=>ram_dout);

  -- Test scenario: load program then run
  stim: process
    -- helper to pack instruction fields: OPCODE(4), RD(3), RS(3), IMM(6)
    function pack(op: integer; rd: integer; rs: integer; imm: integer) return std_logic_vector is
      variable v : unsigned(15 downto 0) := (others => '0');
    begin
      v := unsigned(to_unsigned(op,4)) sll 12;
      v := v or (unsigned(to_unsigned(rd,3)) sll 9);
      v := v or (unsigned(to_unsigned(rs,3)) sll 6);
      v := v or unsigned(to_unsigned(imm,6));
      return std_logic_vector(v);
    end function;
  begin
    -- load instructions into IMEM
    im_load_en <= '1';
    im_load_addr <= "000000"; im_load_data <= pack(1,0,0,45); wait for 10 ns; -- MOV_IMM R0,#45
    im_load_addr <= "000001"; im_load_data <= pack(1,1,0,37); wait for 10 ns; -- MOV_IMM R1,#37
    im_load_addr <= "000010"; im_load_data <= pack(10,0,1,0); wait for 10 ns; -- BCD_ADD R0,R1
    im_load_addr <= "000011"; im_load_data <= pack(1,2,0,100); wait for 10 ns; -- MOV_IMM R2,#100
    im_load_addr <= "000100"; im_load_data <= pack(1,3,0,50); wait for 10 ns;  -- MOV_IMM R3,#50
    im_load_addr <= "000101"; im_load_data <= pack(12,2,3,0); wait for 10 ns; -- SAT_ADD R2,R3
    im_load_en <= '0';
    -- release reset
    rst <= '1'; wait for 20 ns; rst <= '0';
    -- run for some cycles
    wait for 300 ns;
    report "Final PC: " & integer'image(to_integer(unsigned(pc_addr)));
    wait;
  end process;

end architecture;

