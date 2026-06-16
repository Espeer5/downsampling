library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use std.env.stop;

library work;
use work.sdr_types_pkg.all;

entity tb_sdr_downsampler is
end entity;

architecture sim of tb_sdr_downsampler is
  constant CLK_PERIOD : time := 10 ns;

  signal clk        : std_logic := '0';
  signal rst        : std_logic := '1';
  signal adc_valid  : std_logic := '0';
  signal adc_sample : sample_t := (others => '0');
  signal phase_inc  : phase_t := (others => '0');
  signal out_valid  : std_logic;
  signal i_out      : sample_t;
  signal q_out      : sample_t;

  signal output_count : integer := 0;
begin
  clk <= not clk after CLK_PERIOD / 2;

  dut : entity work.sdr_downsampler_top
    port map (
      clk        => clk,
      rst        => rst,
      adc_valid  => adc_valid,
      adc_sample => adc_sample,
      phase_inc  => phase_inc,
      out_valid  => out_valid,
      i_out      => i_out,
      q_out      => q_out
    );

  stimulus_proc : process
    variable tone_sample  : integer := 0;
  begin
    phase_inc <= to_unsigned(65536, PHASE_WIDTH);

    wait for 5 * CLK_PERIOD;
    rst <= '0';
    adc_valid <= '1';

    for sample_index in 0 to 127 loop
      case sample_index mod 16 is
        when 0  => tone_sample := 0;
        when 1  => tone_sample := 3827;
        when 2  => tone_sample := 7071;
        when 3  => tone_sample := 9239;
        when 4  => tone_sample := 10000;
        when 5  => tone_sample := 9239;
        when 6  => tone_sample := 7071;
        when 7  => tone_sample := 3827;
        when 8  => tone_sample := 0;
        when 9  => tone_sample := -3827;
        when 10 => tone_sample := -7071;
        when 11 => tone_sample := -9239;
        when 12 => tone_sample := -10000;
        when 13 => tone_sample := -9239;
        when 14 => tone_sample := -7071;
        when others => tone_sample := -3827;
      end case;

      adc_sample <= to_signed(tone_sample, SAMPLE_WIDTH);
      wait until rising_edge(clk);
    end loop;

    adc_valid <= '0';
    adc_sample <= (others => '0');

    wait for 20 * CLK_PERIOD;
    assert output_count > 0
      report "Expected at least one decimated output sample"
      severity failure;

    report "tb_sdr_downsampler completed successfully";
    stop;
  end process;

  monitor_proc : process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        output_count <= 0;
      elsif out_valid = '1' then
        output_count <= output_count + 1;
        report "out_valid: I=" & integer'image(to_integer(i_out)) &
               " Q=" & integer'image(to_integer(q_out));
      end if;
    end if;
  end process;
end architecture;
