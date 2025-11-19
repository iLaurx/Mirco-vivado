
library ieee; 
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ControlUnit is
  port(
    opcode   : in  std_logic_vector(3 downto 0);
    zero_in  : in  std_logic;
    rd_wen   : out std_logic;
    alu_sel  : out std_logic_vector(3 downto 0);
    use_imm  : out std_logic;
    pc_load  : out std_logic;
    pc_inc   : out std_logic;
    mem_we   : out std_logic
  );
end entity;

architecture rtl of ControlUnit is
begin
  process(opcode, zero_in)
  begin
    -- defaults
    rd_wen <= '0';
    alu_sel <= (others => '0');
    use_imm <= '0';
    pc_load <= '0';
    pc_inc <= '1';
    mem_we <= '0';

    case opcode is
      when "0000" => -- NOP
        null;

      when "0001" => -- MOV_IMM
        rd_wen <= '1';
        use_imm <= '1';
        alu_sel <= "0000";

      when "0010" => -- MOV_REG
        rd_wen <= '1';
        alu_sel <= "0000";

      when "0011" => -- ADD
        rd_wen <= '1';
        alu_sel <= "0001";

      when "0100" => -- SUB
        rd_wen <= '1';
        alu_sel <= "0010";

      when "0101" => -- AND
        rd_wen <= '1';
        alu_sel <= "0011";

      when "0110" => -- OR
        rd_wen <= '1';
        alu_sel <= "0100";

      when "0111" => -- XOR
        rd_wen <= '1';
        alu_sel <= "0101";

      when "1000" => -- SHL
        rd_wen <= '1';
        use_imm <= '1';
        alu_sel <= "0110";

      when "1001" => -- SHR
        rd_wen <= '1';
        use_imm <= '1';
        alu_sel <= "0111";

      when "1010" => -- BCD_ADD
        rd_wen <= '1';
        alu_sel <= "1000";

      when "1011" => -- BCD_SUB
        rd_wen <= '1';
        alu_sel <= "1001";

      when "1110" => -- GRAY_ENC
        rd_wen <= '1';
        alu_sel <= "1100";

      when "1111" => -- GRAY_DEC
        rd_wen <= '1';
        alu_sel <= "1101";

      when others =>
        null;
    end case;
  end process;
end architecture;

