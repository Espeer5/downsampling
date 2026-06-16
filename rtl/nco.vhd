library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.sdr_types_pkg.all;

entity nco is
  port (
    clk       : in  std_logic;
    rst       : in  std_logic;
    phase_inc : in  phase_t;
    sin_out   : out sample_t;
    cos_out   : out sample_t
  );
end entity;

architecture rtl of nco is
  constant LUT_SIZE       : integer := 2 ** LUT_BITS;
  constant QUARTER_CYCLE  : integer := LUT_SIZE / 4;
  constant HALF_CYCLE     : integer := LUT_SIZE / 2;
  constant THREE_QUARTERS : integer := 3 * LUT_SIZE / 4;
  constant SINE_MAX       : integer := 32767;

  signal phase_acc      : phase_t := (others => '0');
  signal lut_addr       : unsigned(LUT_BITS-1 downto 0) := (others => '0');
  signal cos_lut_addr   : unsigned(LUT_BITS-1 downto 0) := (others => '0');
  signal sin_lut_sample : sample_t := (others => '0');
  signal cos_lut_sample : sample_t := (others => '0');

  function sine_lut(addr : unsigned(LUT_BITS-1 downto 0)) return sample_t is
    variable addr_i : integer range 0 to LUT_SIZE-1;
    variable amp_i  : integer range -SINE_MAX to SINE_MAX;
  begin
    addr_i := to_integer(addr);

    -- Small synthesizable sine approximation. It keeps the NCO structure clear
    -- without hiding the design under a long hand-written ROM table.
    if addr_i < QUARTER_CYCLE then
      amp_i := (addr_i * SINE_MAX) / QUARTER_CYCLE;
    elsif addr_i < HALF_CYCLE then
      amp_i := ((HALF_CYCLE - addr_i) * SINE_MAX) / QUARTER_CYCLE;
    elsif addr_i < THREE_QUARTERS then
      amp_i := -(((addr_i - HALF_CYCLE) * SINE_MAX) / QUARTER_CYCLE);
    else
      amp_i := -(((LUT_SIZE - addr_i) * SINE_MAX) / QUARTER_CYCLE);
    end if;

    return to_signed(amp_i, SAMPLE_WIDTH);
  end function;
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        phase_acc <= (others => '0');
      else
        phase_acc <= phase_acc + phase_inc;
      end if;
    end if;
  end process;

  lut_addr       <= phase_acc(PHASE_WIDTH-1 downto PHASE_WIDTH-LUT_BITS);
  cos_lut_addr   <= lut_addr + to_unsigned(QUARTER_CYCLE, LUT_BITS);
  sin_lut_sample <= sine_lut(lut_addr);
  cos_lut_sample <= sine_lut(cos_lut_addr);

  sin_out <= sin_lut_sample;
  cos_out <= cos_lut_sample;
end architecture;
