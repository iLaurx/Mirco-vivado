----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 01:56:45
-- Design Name: 
-- Module Name: PC_tb - Behavioral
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

entity PC_tb is end;

architecture sim of PC_tb is
  signal clk, rst : std_logic := '0';
  signal pc_in : std_logic_vector(5 downto 0);
  signal pc_ld, pc_inc : std_logic;
  signal pc_out : std_logic_vector(5 downto 0);
begin
  uut: entity work.PC port map(clk=>clk, rst=>rst, pc_in=>pc_in, pc_ld=>pc_ld, pc_inc=>pc_inc, pc_out=>pc_out);

  clk_proc: process begin clk <= '0'; wait for 5 ns; clk <= '1'; wait for 5 ns; end process;

  stim: process
  begin
    rst <= '1'; wait for 20 ns; rst <= '0';
    pc_inc <= '1'; wait for 40 ns; pc_inc <= '0';
    pc_ld <= '1'; pc_in <= "001010"; wait for 10 ns; pc_ld <= '0';
    wait for 30 ns;
    report "PC_out = " & integer'image(to_integer(unsigned(pc_out)));
    wait;
  end process;
end architecture;
