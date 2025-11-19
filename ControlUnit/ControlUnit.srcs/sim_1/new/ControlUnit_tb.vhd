

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ControlUnit_tb is
end entity;

architecture tb of ControlUnit_tb is

  -- DUT signals
  signal opcode   : std_logic_vector(3 downto 0) := (others => '0');
  signal zero_in  : std_logic := '0';

  signal rd_wen   : std_logic;
  signal alu_sel  : std_logic_vector(3 downto 0);
  signal use_imm  : std_logic;
  signal pc_load  : std_logic;
  signal pc_inc   : std_logic;
  signal mem_we   : std_logic;

begin

  -- Instantiate the DUT
  DUT: entity work.ControlUnit
    port map(
      opcode   => opcode,
      zero_in  => zero_in,
      rd_wen   => rd_wen,
      alu_sel  => alu_sel,
      use_imm  => use_imm,
      pc_load  => pc_load,
      pc_inc   => pc_inc,
      mem_we   => mem_we
    );

  -- Stimulus process
  stim_proc: process
  begin
    --------------------------------------------------------------------
    report "TEST: NOP (0000)";
    opcode <= "0000";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: MOV_IMM (0001)";
    opcode <= "0001";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: MOV_REG (0010)";
    opcode <= "0010";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: ADD (0011)";
    opcode <= "0011";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: SUB (0100)";
    opcode <= "0100";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: AND (0101)";
    opcode <= "0101";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: OR (0110)";
    opcode <= "0110";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: XOR (0111)";
    opcode <= "0111";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: SHL (1000)";
    opcode <= "1000";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: SHR (1001)";
    opcode <= "1001";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: BCD_ADD (1010)";
    opcode <= "1010";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: BCD_SUB (1011)";
    opcode <= "1011";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: GRAY_ENC (1100)";
    opcode <= "1100";
    wait for 20 ns;

    --------------------------------------------------------------------
    report "TEST: GRAY_DEC (1101)";
    opcode <= "1101";
    wait for 20 ns;

    report "FIN DEL TESTBENCH";
    wait;
  end process;

end architecture;

