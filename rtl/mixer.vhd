library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.sdr_types_pkg.all;

entity mixer is
  port (
    adc_sample : in  sample_t;
    nco_sin    : in  sample_t;
    nco_cos    : in  sample_t;
    i_mixed    : out mixed_t;
    q_mixed    : out mixed_t
  );
end entity;

architecture rtl of mixer is
  signal neg_nco_sin : sample_t;
  signal i_product   : mixed_t;
  signal q_product   : mixed_t;
begin
  neg_nco_sin <= -nco_sin;
  i_product   <= adc_sample * nco_cos;
  q_product   <= adc_sample * neg_nco_sin;

  i_mixed <= i_product;
  q_mixed <= q_product;
end architecture;
