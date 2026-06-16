library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package sdr_types_pkg is
  constant SAMPLE_WIDTH : integer := 16;
  constant PHASE_WIDTH  : integer := 24;
  constant LUT_BITS     : integer := 8;
  constant MIXER_WIDTH  : integer := 32;
  constant FIR_TAPS     : integer := 16;
  constant DECIM_FACTOR : integer := 4;

  subtype sample_t is signed(SAMPLE_WIDTH-1 downto 0);
  subtype phase_t  is unsigned(PHASE_WIDTH-1 downto 0);
  subtype mixed_t  is signed(MIXER_WIDTH-1 downto 0);

  type sample_array_t is array (natural range <>) of sample_t;
end package;
