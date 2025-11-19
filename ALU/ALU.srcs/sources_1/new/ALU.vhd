library ieee; 
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU is
  port(
    A      : in  std_logic_vector(7 downto 0);
    B      : in  std_logic_vector(7 downto 0);
    ALUop  : in  std_logic_vector(3 downto 0);
    Imm    : in  std_logic_vector(5 downto 0);
    Result : out std_logic_vector(7 downto 0);
    Carry  : out std_logic;
    Zero   : out std_logic;
    Overflow : out std_logic
  );
end entity;

architecture rtl of ALU is

  function bcd_add(a: std_logic_vector(7 downto 0); b: std_logic_vector(7 downto 0)) 
    return std_logic_vector is
    variable lo_a : integer := to_integer(unsigned(a(3 downto 0)));
    variable hi_a : integer := to_integer(unsigned(a(7 downto 4)));
    variable lo_b : integer := to_integer(unsigned(b(3 downto 0)));
    variable hi_b : integer := to_integer(unsigned(b(7 downto 4)));
    variable lo_s : integer := lo_a + lo_b;
    variable carry_lo : integer := 0;
    variable hi_s : integer;
    variable out_lo : integer;
    variable out_hi : integer;
  begin
    if lo_s > 9 then
      out_lo := lo_s - 10;
      carry_lo := 1;
    else
      out_lo := lo_s;
    end if;

    hi_s := hi_a + hi_b + carry_lo;
    if hi_s > 9 then
      out_hi := hi_s - 10;
    else
      out_hi := hi_s;
    end if;

    return std_logic_vector(to_unsigned(out_hi*16 + out_lo, 8));
  end function;

  function bcd_sub(a: std_logic_vector(7 downto 0); b: std_logic_vector(7 downto 0)) 
    return std_logic_vector is
    variable val_a : integer := (to_integer(unsigned(a(7 downto 4))) * 10) + to_integer(unsigned(a(3 downto 0)));
    variable val_b : integer := (to_integer(unsigned(b(7 downto 4))) * 10) + to_integer(unsigned(b(3 downto 0)));
    variable diff  : integer := val_a - val_b;
    variable hi, lo : integer;
  begin
    if diff < 0 then diff := 0; end if;
    hi := diff / 10;
    lo := diff mod 10;
    return std_logic_vector(to_unsigned(hi*16 + lo, 8));
  end function;

  function gray_encode(x: std_logic_vector(7 downto 0)) return std_logic_vector is
    variable a : unsigned(7 downto 0) := unsigned(x);
    variable g : unsigned(7 downto 0);
  begin
    g := a xor (a srl 1);
    return std_logic_vector(g);
  end function;

  function gray_decode(gv: std_logic_vector(7 downto 0)) return std_logic_vector is
    variable g : unsigned(7 downto 0) := unsigned(gv);
    variable b : unsigned(7 downto 0) := (others => '0');
  begin
    b(7) := g(7);
    for i in 6 downto 0 loop
      b(i) := b(i+1) xor g(i);
    end loop;
    return std_logic_vector(b);
  end function;

begin
  process(A,B,ALUop,Imm)
    variable alu_tmp  : std_logic_vector(7 downto 0) := (others => '0');
    variable carry_v  : std_logic := '0';
    variable ovf_v    : std_logic := '0';
    variable tmp8     : unsigned(7 downto 0);
    variable sum9     : unsigned(8 downto 0);
    variable diff_s   : signed(8 downto 0);
    variable shift_amt: integer := 0;
  begin
    alu_tmp := (others => '0');
    carry_v := '0';
    ovf_v := '0';
    shift_amt := to_integer(unsigned(Imm(2 downto 0)));

    case ALUop is
      when "0000" => -- PASS A
        alu_tmp := A;

      when "0001" => -- ADD
        sum9 := ('0' & unsigned(A)) + ('0' & unsigned(B));
        alu_tmp := std_logic_vector(sum9(7 downto 0));
        carry_v := sum9(8);

      when "0010" => -- SUB
        diff_s := signed('0' & A) - signed('0' & B);
        alu_tmp := std_logic_vector(unsigned(diff_s(7 downto 0)));

      when "0011" => -- AND
        alu_tmp := A and B;

      when "0100" => -- OR
        alu_tmp := A or B;

      when "0101" => -- XOR
        alu_tmp := A xor B;

      when "0110" => -- SHL
        tmp8 := shift_left(unsigned(A), shift_amt);
        alu_tmp := std_logic_vector(tmp8);

      when "0111" => -- SHR
        tmp8 := shift_right(unsigned(A), shift_amt);
        alu_tmp := std_logic_vector(tmp8);

      when "1000" => -- BCD_ADD
        alu_tmp := bcd_add(A,B);

      when "1001" => -- BCD_SUB
        alu_tmp := bcd_sub(A,B);

      when "1100" => -- GRAY_ENC
        alu_tmp := gray_encode(A);

      when "1101" => -- GRAY_DEC
        alu_tmp := gray_decode(A);

      when others =>
        alu_tmp := (others => '0');
    end case;

    Result <= alu_tmp;
    Carry  <= carry_v;
    Overflow <= ovf_v;

    if unsigned(alu_tmp) = 0 then
      Zero <= '1';
    else
      Zero <= '0';
    end if;
  end process;
end architecture;

