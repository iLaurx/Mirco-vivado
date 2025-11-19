----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 02:17:21
-- Design Name: 
-- Module Name: InstrMem_tb - Behavioral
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

entity InstrMem_tb is
end entity;

architecture tb of InstrMem_tb is

    -- Señales
    signal clk_tb       : std_logic := '0';
    signal addr_tb      : std_logic_vector(5 downto 0) := (others => '0');
    signal dout_tb      : std_logic_vector(15 downto 0);

    signal load_en_tb   : std_logic := '0';
    signal load_addr_tb : std_logic_vector(5 downto 0) := (others => '0');
    signal load_data_tb : std_logic_vector(15 downto 0) := (others => '0');

begin

    --------------------------------------------------------------------
    -- Instancia del DUT
    --------------------------------------------------------------------
    DUT: entity work.InstrMem
        port map (
            clk       => clk_tb,
            addr      => addr_tb,
            dout      => dout_tb,
            load_en   => load_en_tb,
            load_addr => load_addr_tb,
            load_data => load_data_tb
        );

    --------------------------------------------------------------------
    -- Generación del reloj
    --------------------------------------------------------------------
    clk_process : process
    begin
        clk_tb <= '0';
        wait for 10 ns;
        clk_tb <= '1';
        wait for 10 ns;
    end process;

    --------------------------------------------------------------------
    -- Estímulos
    --------------------------------------------------------------------
    stim_process : process
    begin

        --------------------------------------------------------------
        -- Cargar instrucciones en memoria
        --------------------------------------------------------------

        -- Instrucción 1: 0xABCD en la dirección 0
        load_en_tb   <= '1';
        load_addr_tb <= std_logic_vector(to_unsigned(0, 6));
        load_data_tb <= x"ABCD";
        wait for 20 ns;

        -- Instrucción 2: 0x1234 en la dirección 1
        load_addr_tb <= std_logic_vector(to_unsigned(1, 6));
        load_data_tb <= x"1234";
        wait for 20 ns;

        -- Instrucción 3: 0xFACE en la dirección 2
        load_addr_tb <= std_logic_vector(to_unsigned(2, 6));
        load_data_tb <= x"FACE";
        wait for 20 ns;

        -- Detener escritura
        load_en_tb <= '0';
        load_data_tb <= (others => '0');

        --------------------------------------------------------------
        -- Lecturas secuenciales
        --------------------------------------------------------------

        -- Leer dirección 0 → espera ver ABCD
        addr_tb <= std_logic_vector(to_unsigned(0, 6));
        wait for 20 ns;

        -- Leer dirección 1 → espera ver 1234
        addr_tb <= std_logic_vector(to_unsigned(1, 6));
        wait for 20 ns;

        -- Leer dirección 2 → espera ver FACE
        addr_tb <= std_logic_vector(to_unsigned(2, 6));
        wait for 20 ns;

        --------------------------------------------------------------
        -- Fin de prueba
        --------------------------------------------------------------
        wait;

    end process;

end architecture;
