----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 01:38:45
-- Design Name: 
-- Module Name: RegisterFile - Behavioral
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

entity RegisterFile is
  port(
    clk   : in  std_logic;
    rst   : in  std_logic;
    rs_idx: in  std_logic_vector(2 downto 0);
    rt_idx: in  std_logic_vector(2 downto 0);
    rd_idx: in  std_logic_vector(2 downto 0);
    rd_wen: in  std_logic;
    rd_data: in std_logic_vector(7 downto 0);
    rs_data: out std_logic_vector(7 downto 0);
    rt_data: out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of RegisterFile is
  type regfile_t is array(0 to 7) of std_logic_vector(7 downto 0);
  signal regs : regfile_t := (others => (others => '0'));
begin
  rs_data <= regs(to_integer(unsigned(rs_idx)));
  rt_data <= regs(to_integer(unsigned(rt_idx)));

  process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        regs <= (others => (others => '0'));
      else
        if rd_wen = '1' then
          regs(to_integer(unsigned(rd_idx))) <= rd_data;
        end if;
      end if;
    end if;
  end process;
end architecture;
