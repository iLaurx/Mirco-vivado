----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 01:40:18
-- Design Name: 
-- Module Name: RegisterFile_tb - Behavioral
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

entity RegisterFile_tb is
end entity;

architecture tb of RegisterFile_tb is

    -- Señales del testbench
    signal clk_tb     : std_logic := '0';
    signal rst_tb     : std_logic := '0';

    signal rs_idx_tb  : std_logic_vector(2 downto 0) := (others => '0');
    signal rt_idx_tb  : std_logic_vector(2 downto 0) := (others => '0');
    signal rd_idx_tb  : std_logic_vector(2 downto 0) := (others => '0');

    signal rd_wen_tb  : std_logic := '0';
    signal rd_data_tb : std_logic_vector(7 downto 0) := (others => '0');

    signal rs_data_tb : std_logic_vector(7 downto 0);
    signal rt_data_tb : std_logic_vector(7 downto 0);

begin

    --------------------------------------------------------------------
    -- Instancia del DUT (Device Under Test)
    --------------------------------------------------------------------
    DUT: entity work.RegisterFile
        port map (
            clk      => clk_tb,
            rst      => rst_tb,
            rs_idx   => rs_idx_tb,
            rt_idx   => rt_idx_tb,
            rd_idx   => rd_idx_tb,
            rd_wen   => rd_wen_tb,
            rd_data  => rd_data_tb,
            rs_data  => rs_data_tb,
            rt_data  => rt_data_tb
        );

    --------------------------------------------------------------------
    -- Generación del reloj
    --------------------------------------------------------------------
    clk_process: process
    begin
        clk_tb <= '0';
        wait for 10 ns;
        clk_tb <= '1';
        wait for 10 ns;
    end process;

    --------------------------------------------------------------------
    -- Estímulos
    --------------------------------------------------------------------
    stim_process: process
    begin
        -------------------------------

