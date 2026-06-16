library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.sdr_types_pkg.all;

entity decimator is
  port (
    clk        : in  std_logic;
    rst        : in  std_logic;
    in_valid   : in  std_logic;
    sample_in  : in  sample_t;
    out_valid  : out std_logic;
    sample_out : out sample_t
  );
end entity;

architecture rtl of decimator is
  signal decim_counter       : integer range 0 to DECIM_FACTOR-1 := 0;
  signal decim_output_valid  : std_logic := '0';
  signal decim_output_sample : sample_t := (others => '0');
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        decim_counter       <= 0;
        decim_output_valid  <= '0';
        decim_output_sample <= (others => '0');
      else
        decim_output_valid <= '0';

        if in_valid = '1' then
          if decim_counter = DECIM_FACTOR - 1 then
            decim_output_sample <= sample_in;
            decim_output_valid  <= '1';
            decim_counter       <= 0;
          else
            decim_counter <= decim_counter + 1;
          end if;
        end if;
      end if;
    end if;
  end process;

  out_valid  <= decim_output_valid;
  sample_out <= decim_output_sample;
end architecture;
