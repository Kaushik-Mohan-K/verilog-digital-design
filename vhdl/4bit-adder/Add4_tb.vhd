library IEEE;
use IEEE.std_logic_1164.all;

entity Add4_tb is
end Add4_tb;

architecture sim of Add4_tb is
  component Add4 is
    port (
      Data1, Data2 : in  std_logic_vector(3 downto 0);
      Cin          : in  std_logic;
      Cout         : out std_logic;
      Sum          : out std_logic_vector(3 downto 0)
    );
  end component;

  signal Data1_in, Data2_in, Sum_out : std_logic_vector(3 downto 0);
  signal Cin_in, Cout_out            : std_logic;

begin
  DUT: Add4 port map (
    Data1 => Data1_in,
    Data2 => Data2_in,
    Cin   => Cin_in,
    Cout  => Cout_out,
    Sum   => Sum_out
  );

  process
  begin
    Data1_in <= "0001"; Data2_in <= "0010"; Cin_in <= '0'; -- 1 + 2 = 3
    wait for 10 ns;

    Data1_in <= "0101"; Data2_in <= "0011"; Cin_in <= '1'; -- 5 + 3 + 1 = 9
    wait for 10 ns;

    Data1_in <= "1111"; Data2_in <= "0001"; Cin_in <= '0'; -- 15 + 1 = 0, Cout = 1
    wait for 10 ns;

    wait;
  end process;
end sim;