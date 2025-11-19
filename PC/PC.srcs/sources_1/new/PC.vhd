----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 01:54:56
-- Design Name: 
-- Module Name: PC - Behavioral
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

entity PC is
  port(
    clk   : in  std_logic;
    rst   : in  std_logic;
    pc_in : in  std_logic_vector(5 downto 0);  -- load value
    pc_ld : in  std_logic;    -- synchronous load
    pc_inc: in  std_logic;    -- increment when '1'
    pc_out: out std_logic_vector(5 downto 0)
  );
end entity;

architecture rtl of PC is
  signal pc_reg : unsigned(5 downto 0) := (others => '0');
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        pc_reg <= (others => '0');
      elsif pc_ld = '1' then
        pc_reg <= unsigned(pc_in);
      elsif pc_inc = '1' then
        pc_reg <= pc_reg + 1;
      end if;
    end if;
  end process;
  pc_out <= std_logic_vector(pc_reg);
end architecture;

