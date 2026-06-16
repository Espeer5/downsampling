library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.sdr_types_pkg.all;

entity low_pass_fir is
  port (
    clk        : in  std_logic;
    rst        : in  std_logic;
    in_valid   : in  std_logic;
    sample_in  : in  mixed_t;
    out_valid  : out std_logic;
    sample_out : out sample_t
  );
end entity;

architecture rtl of low_pass_fir is
  constant COEFF_WIDTH : integer := 16;
  constant COEFF_SHIFT : integer := 8;
  constant SCALE_SHIFT : integer := (SAMPLE_WIDTH - 1) + COEFF_SHIFT;

  subtype coeff_t is signed(COEFF_WIDTH-1 downto 0);
  subtype product_t is signed(MIXER_WIDTH + COEFF_WIDTH - 1 downto 0);
  subtype acc_t is signed(MIXER_WIDTH + COEFF_WIDTH + 7 downto 0);

  type delay_line_t is array (0 to FIR_TAPS-1) of mixed_t;
  type coeff_array_t is array (0 to FIR_TAPS-1) of coeff_t;

  constant FIR_COEFFS : coeff_array_t := (
    to_signed(-1,  COEFF_WIDTH),
    to_signed(-2,  COEFF_WIDTH),
    to_signed(0,   COEFF_WIDTH),
    to_signed(6,   COEFF_WIDTH),
    to_signed(16,  COEFF_WIDTH),
    to_signed(28,  COEFF_WIDTH),
    to_signed(40,  COEFF_WIDTH),
    to_signed(41,  COEFF_WIDTH),
    to_signed(41,  COEFF_WIDTH),
    to_signed(40,  COEFF_WIDTH),
    to_signed(28,  COEFF_WIDTH),
    to_signed(16,  COEFF_WIDTH),
    to_signed(6,   COEFF_WIDTH),
    to_signed(0,   COEFF_WIDTH),
    to_signed(-2,  COEFF_WIDTH),
    to_signed(-1,  COEFF_WIDTH)
  );

  signal delay_line         : delay_line_t := (others => (others => '0'));
  signal fir_accumulator    : acc_t := (others => '0');
  signal scaled_fir_sample  : acc_t := (others => '0');
  signal fir_output_sample  : sample_t := (others => '0');
  signal fir_output_valid   : std_logic := '0';
begin
  process (clk)
    variable next_delay_line : delay_line_t;
    variable product_v       : product_t;
    variable accumulator_v   : acc_t;
    variable scaled_v        : acc_t;
  begin
    if rising_edge(clk) then
      if rst = '1' then
        delay_line        <= (others => (others => '0'));
        fir_accumulator   <= (others => '0');
        scaled_fir_sample <= (others => '0');
        fir_output_sample <= (others => '0');
        fir_output_valid  <= '0';
      else
        fir_output_valid <= '0';

        if in_valid = '1' then
          next_delay_line := delay_line;
          next_delay_line(0) := sample_in;

          for tap_index in 1 to FIR_TAPS-1 loop
            next_delay_line(tap_index) := delay_line(tap_index-1);
          end loop;

          accumulator_v := (others => '0');
          for tap_index in 0 to FIR_TAPS-1 loop
            product_v := resize(next_delay_line(tap_index) * FIR_COEFFS(tap_index), product_v'length);
            accumulator_v := accumulator_v + resize(product_v, accumulator_v'length);
          end loop;

          scaled_v := shift_right(accumulator_v, SCALE_SHIFT);

          delay_line        <= next_delay_line;
          fir_accumulator   <= accumulator_v;
          scaled_fir_sample <= scaled_v;
          fir_output_sample <= resize(scaled_v, SAMPLE_WIDTH);
          fir_output_valid  <= '1';
        end if;
      end if;
    end if;
  end process;

  out_valid  <= fir_output_valid;
  sample_out <= fir_output_sample;
end architecture;
