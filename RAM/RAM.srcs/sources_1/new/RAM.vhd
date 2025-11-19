----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 02:00:50
-- Design Name: 
-- Module Name: RAM - Behavioral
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

entity RAM is
  generic (ADDR_WIDTH: integer := 6); -- 64 locations
  port(
    clk    : in std_logic;
    addr   : in std_logic_vector(ADDR_WIDTH-1 downto 0);
    din    : in std_logic_vector(7 downto 0);
    we     : in std_logic;
    dout   : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of RAM is
  type ram_t is array(0 to 2**ADDR_WIDTH -1) of std_logic_vector(7 downto 0);
  signal mem : ram_t := (others => (others => '0'));
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if we = '1' then
        mem(to_integer(unsigned(addr))) <= din;
      end if;
      dout <= mem(to_integer(unsigned(addr)));
    end if;
  end process;
end architecture;
