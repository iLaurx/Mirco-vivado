----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 02:53:13
-- Design Name: 
-- Module Name: microprocesador - Behavioral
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

entity microprocesador is
  port(
    clk  : in std_logic;
    rst  : in std_logic;
    -- debug outputs
    dbg_pc : out std_logic_vector(5 downto 0);
    dbg_r0 : out std_logic_vector(7 downto 0)
  );
end entity;

architecture structural of microprocesador is
  -- internal signals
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
  signal pc_inc    : std_logic;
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
  -- PC
  PC_inst: entity work.PC port map(clk=>clk, rst=>rst, pc_in=>instr(5 downto 0), pc_ld=>pc_load, pc_inc=>pc_inc, pc_out=>pc_addr);

  -- Instruction Memory (connect addr=pc_addr)
  IMEM: entity work.InstrMem port map(clk=>clk, addr=>pc_addr, dout=>instr, load_en=>im_load_en, load_addr=>im_load_addr, load_data=>im_load_data);

  -- Control Unit -> decodes opcode
  CU: entity work.ControlUnit port map(opcode=>instr(15 downto 12), zero_in=>alu_zero, rd_wen=>rd_wen, alu_sel=>alu_sel, use_imm=>use_imm, pc_load=>pc_load, pc_inc=>pc_inc, mem_we=>mem_we);

  -- Register file indices from instruction
  rs_idx <= instr(8 downto 6);
  rt_idx <= instr(8 downto 6); -- reuse naming (rt same as rs for this ISA)
  rd_idx <= instr(11 downto 9);

  -- Register file
  RF: entity work.RegisterFile port map(clk=>clk, rst=>rst, rs_idx=>rs_idx, rt_idx=>rt_idx, rd_idx=>rd_idx, rd_wen=>rd_wen, rd_data=>alu_result, rs_data=>rs_data, rt_data=>rt_data);

  -- ALU: A = rd register (current rd content), B = (use_imm ? IMM : rs_data)
  ALU_inst: entity work.ALU port map(A=>rd_in, B => (others => '0'), ALUop=>alu_sel, Imm=>instr(5 downto 0), Result=>alu_result, Carry=>alu_carry, Zero=>alu_zero, Overflow=>alu_ovf);

  -- rd_in is current rd register value (read from RF). To get that, we route rt_data or rs_data depending:
  rd_in <= rs_data; -- In our simple datapath we use rs_data as ALU A operand (you can change mapping as needed)

  -- RAM (data memory) - simple usage example, address from lower bits of ALU result
  ram_addr <= alu_result(5 downto 0);
  DataRAM: entity work.RAM port map(clk=>clk, addr=>ram_addr, din=>rs_data, we=>mem_we, dout=>ram_dout);

  -- debug outputs
  dbg_pc <= pc_addr;
  dbg_r0 <= (others => '0'); -- to display R0 you'd need RF to expose regs or add output ports; left zero for clarity

end architecture;

