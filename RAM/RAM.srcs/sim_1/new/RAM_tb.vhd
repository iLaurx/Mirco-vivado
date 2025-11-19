----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 02:01:38
-- Design Name: 
-- Module Name: RAM_tb - Behavioral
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

entity RAM_tb is
end entity;

architecture tb of RAM_tb is

    -- Parámetro igual al de la RAM real
    constant ADDR_WIDTH : integer := 6;

    -- Señales del TB
    signal clk_tb  : std_logic := '0';
    signal addr_tb : std_logic_vector(ADDR_WIDTH-1 downto 0) := (others => '0');
    signal din_tb  : std_logic_vector(7 downto 0) := (others => '0');
    signal we_tb   : std_logic := '0';
    signal dout_tb : std_logic_vector(7 downto 0);

begin

    ---------------------------------------------------------------------
    -- Instancia de la RAM
    ---------------------------------------------------------------------
    DUT: entity work.RAM
        generic map (
            ADDR_WIDTH => ADDR_WIDTH
        )
        port map (
            clk  => clk_tb,
            addr => addr_tb,
            din  => din_tb,
            we   => we_tb,
            dout => dout_tb
        );

    ---------------------------------------------------------------------
    -- Reloj
    ---------------------------------------------------------------------
    clk_process : process
    begin
        clk_tb <= '0';
        wait for 10 ns;
        clk_tb <= '1';
        wait for 10 ns;
    end process;

    ---------------------------------------------------------------------
    -- Estímulos de prueba
    ---------------------------------------------------------------------

