library ieee; 
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU_tb is
end entity;

architecture tb of ALU_tb is

    signal A, B       : std_logic_vector(7 downto 0);
    signal ALUop      : std_logic_vector(3 downto 0);
    signal Imm        : std_logic_vector(5 downto 0);
    signal Result     : std_logic_vector(7 downto 0);
    signal Carry      : std_logic;
    signal Zero       : std_logic;
    signal Overflow   : std_logic;

begin

    UUT: entity work.ALU
        port map(
            A       => A,
            B       => B,
            ALUop   => ALUop,
            Imm     => Imm,
            Result  => Result,
            Carry   => Carry,
            Zero    => Zero,
            Overflow=> Overflow
        );

    stim_proc: process
    begin
        
        ---------------------------------------------------------------------
        -- Operaciones básicas
        ---------------------
 -- GRAY ENCODE
        A <= x"8A";
        ALUop <= "1100";
        wait for 20 ns;

        -- GRAY DECODE
        ALUop <= "1101";
        wait for 20 ns;

        wait;
    end process;

end architecture;
