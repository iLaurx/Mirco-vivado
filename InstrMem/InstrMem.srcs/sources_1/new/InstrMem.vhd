----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 02:15:10
-- Design Name: 
-- Module Name: InstrMem - Behavioral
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

entity InstrMem is
  port(
    clk       : in std_logic;
    addr      : in std_logic_vector(5 downto 0);
    dout      : out std_logic_vector(15 downto 0);
    -- load interface for testbench / programming
    load_en   : in std_logic;
    load_addr : in std_logic_vector(5 downto 0);
    load_data : in std_logic_vector(15 downto 0)
  );
end entity;

architecture rtl of InstrMem is
  type mem_t is array(0 to 63) of std_logic_vector(15 downto 0);
  signal mem : mem_t := (others => (others => '0'));
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if load_en = '1' then
        mem(to_integer(unsigned(load_addr))) <= load_data;
      end if;
      dout <= mem(to_integer(unsigned(addr)));
    end if;
  end process;
end architecture;

