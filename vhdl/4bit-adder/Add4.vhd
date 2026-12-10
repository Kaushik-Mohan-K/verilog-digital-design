-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;

use IEEE.numeric_std.all;

--Entity
entity Add4 is port (
Data1, Data2: in std_logic_vector (3 downto 0);
Cin : in std_logic;
Cout : out std_logic;
Sum: out std_logic_vector (3 downto 0));
end entity Add4;
--Architecture
architecture RTL of Add4 is
signal Out5bit: std_logic_vector(4 downto 0);
begin
Out5bit <= std_logic_vector( unsigned('0' & Data1) + unsigned('0' & Data2) + unsigned'("0000" & Cin) );
Sum<= Out5bit(3 downto 0);
--4 bits
Cout<= Out5bit(4);
--5th bit
end architecture RTL;