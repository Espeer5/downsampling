library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
library work;
use work.sdr_types_pkg.all;
entity sdr_downsampler_top is
  port (
    clk: in std_logic;
    rst: in std_logic;
    adc_valid: in std_logic;
    adc_sample: in sample_t;
    phase_inc: in phase_t;
    out_valid: out std_logic;
    i_out: out sample_t;
    q_out: out sample_t
  );
end entity;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decimator_Brtl is
  port (
    clk : in std_logic;
    rst : in std_logic;
    in_valid : in std_logic;
    sample_in : in std_logic_vector (15 downto 0);
    out_valid : out std_logic;
    sample_out : out std_logic_vector (15 downto 0));
end entity decimator_Brtl;

architecture rtl of decimator_Brtl is
  signal decim_counter : std_logic_vector (1 downto 0);
  signal decim_output_valid : std_logic;
  signal decim_output_sample : std_logic_vector (15 downto 0);
  signal n393 : std_logic_vector (31 downto 0);
  signal n395 : std_logic;
  signal n396 : std_logic_vector (31 downto 0);
  signal n398 : std_logic_vector (31 downto 0);
  signal n399 : std_logic_vector (1 downto 0);
  signal n401 : std_logic_vector (1 downto 0);
  signal n404 : std_logic;
  signal n405 : std_logic_vector (15 downto 0);
  signal n406 : std_logic_vector (1 downto 0);
  signal n408 : std_logic;
  signal n410 : std_logic;
  signal n412 : std_logic_vector (1 downto 0);
  signal n414 : std_logic;
  signal n416 : std_logic_vector (15 downto 0);
  signal n421 : std_logic_vector (1 downto 0) := "00";
  signal n422 : std_logic := '0';
  signal n423 : std_logic_vector (15 downto 0) := "0000000000000000";
begin
  out_valid <= decim_output_valid;
  sample_out <= decim_output_sample;
  -- rtl/decimator.vhd:20:10
  decim_counter <= n421; -- (isignal)
  -- rtl/decimator.vhd:21:10
  decim_output_valid <= n422; -- (isignal)
  -- rtl/decimator.vhd:22:10
  decim_output_sample <= n423; -- (isignal)
  -- rtl/decimator.vhd:35:28
  n393 <= "000000000000000000000000000000" & decim_counter;  --  uext
  -- rtl/decimator.vhd:35:28
  n395 <= '1' when n393 = "00000000000000000000000000000011" else '0';
  -- rtl/decimator.vhd:40:44
  n396 <= "000000000000000000000000000000" & decim_counter;  --  uext
  -- rtl/decimator.vhd:40:44
  n398 <= std_logic_vector (unsigned (n396) + unsigned'("00000000000000000000000000000001"));
  -- rtl/decimator.vhd:40:30
  n399 <= n398 (1 downto 0);  --  trunc
  -- rtl/decimator.vhd:35:11
  n401 <= n399 when n395 = '0' else "00";
  -- rtl/decimator.vhd:35:11
  n404 <= '0' when n395 = '0' else '1';
  -- rtl/decimator.vhd:34:9
  n405 <= decim_output_sample when n410 = '0' else sample_in;
  -- rtl/decimator.vhd:34:9
  n406 <= decim_counter when in_valid = '0' else n401;
  -- rtl/decimator.vhd:34:9
  n408 <= '0' when in_valid = '0' else n404;
  -- rtl/decimator.vhd:34:9
  n410 <= n395 and in_valid;
  -- rtl/decimator.vhd:27:7
  n412 <= n406 when rst = '0' else "00";
  -- rtl/decimator.vhd:27:7
  n414 <= n408 when rst = '0' else '0';
  -- rtl/decimator.vhd:27:7
  n416 <= n405 when rst = '0' else "0000000000000000";
  -- rtl/decimator.vhd:26:5
  process (clk)
  begin
    if rising_edge (clk) then
      n421 <= n412;
    end if;
  end process;
  -- rtl/decimator.vhd:26:5
  process (clk)
  begin
    if rising_edge (clk) then
      n422 <= n414;
    end if;
  end process;
  -- rtl/decimator.vhd:26:5
  process (clk)
  begin
    if rising_edge (clk) then
      n423 <= n416;
    end if;
  end process;
end rtl;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity low_pass_fir_Brtl is
  port (
    clk : in std_logic;
    rst : in std_logic;
    in_valid : in std_logic;
    sample_in : in std_logic_vector (31 downto 0);
    out_valid : out std_logic;
    sample_out : out std_logic_vector (15 downto 0));
end entity low_pass_fir_Brtl;

architecture rtl of low_pass_fir_Brtl is
  signal delay_line : std_logic_vector (511 downto 0);
  signal fir_output_sample : std_logic_vector (15 downto 0);
  signal fir_output_valid : std_logic;
  signal n182 : std_logic_vector (31 downto 0);
  signal n184 : std_logic_vector (31 downto 0);
  signal n186 : std_logic_vector (31 downto 0);
  signal n188 : std_logic_vector (31 downto 0);
  signal n190 : std_logic_vector (31 downto 0);
  signal n192 : std_logic_vector (31 downto 0);
  signal n194 : std_logic_vector (31 downto 0);
  signal n196 : std_logic_vector (31 downto 0);
  signal n198 : std_logic_vector (31 downto 0);
  signal n200 : std_logic_vector (31 downto 0);
  signal n202 : std_logic_vector (31 downto 0);
  signal n204 : std_logic_vector (31 downto 0);
  signal n206 : std_logic_vector (31 downto 0);
  signal n208 : std_logic_vector (31 downto 0);
  signal n210 : std_logic_vector (31 downto 0);
  signal n211 : std_logic_vector (511 downto 0);
  signal n212 : std_logic_vector (31 downto 0);
  signal n213 : std_logic_vector (47 downto 0);
  signal n216 : std_logic_vector (47 downto 0);
  signal n217 : std_logic_vector (55 downto 0);
  signal n219 : std_logic_vector (55 downto 0);
  signal n221 : std_logic_vector (511 downto 0);
  signal n222 : std_logic_vector (31 downto 0);
  signal n223 : std_logic_vector (47 downto 0);
  signal n226 : std_logic_vector (47 downto 0);
  signal n227 : std_logic_vector (55 downto 0);
  signal n228 : std_logic_vector (55 downto 0);
  signal n229 : std_logic_vector (511 downto 0);
  signal n230 : std_logic_vector (31 downto 0);
  signal n231 : std_logic_vector (47 downto 0);
  signal n234 : std_logic_vector (47 downto 0);
  signal n235 : std_logic_vector (55 downto 0);
  signal n236 : std_logic_vector (55 downto 0);
  signal n237 : std_logic_vector (511 downto 0);
  signal n238 : std_logic_vector (31 downto 0);
  signal n239 : std_logic_vector (47 downto 0);
  signal n242 : std_logic_vector (47 downto 0);
  signal n243 : std_logic_vector (55 downto 0);
  signal n244 : std_logic_vector (55 downto 0);
  signal n245 : std_logic_vector (511 downto 0);
  signal n246 : std_logic_vector (31 downto 0);
  signal n247 : std_logic_vector (47 downto 0);
  signal n250 : std_logic_vector (47 downto 0);
  signal n251 : std_logic_vector (55 downto 0);
  signal n252 : std_logic_vector (55 downto 0);
  signal n253 : std_logic_vector (511 downto 0);
  signal n254 : std_logic_vector (31 downto 0);
  signal n255 : std_logic_vector (47 downto 0);
  signal n258 : std_logic_vector (47 downto 0);
  signal n259 : std_logic_vector (55 downto 0);
  signal n260 : std_logic_vector (55 downto 0);
  signal n261 : std_logic_vector (511 downto 0);
  signal n262 : std_logic_vector (31 downto 0);
  signal n263 : std_logic_vector (47 downto 0);
  signal n266 : std_logic_vector (47 downto 0);
  signal n267 : std_logic_vector (55 downto 0);
  signal n268 : std_logic_vector (55 downto 0);
  signal n269 : std_logic_vector (511 downto 0);
  signal n270 : std_logic_vector (31 downto 0);
  signal n271 : std_logic_vector (47 downto 0);
  signal n274 : std_logic_vector (47 downto 0);
  signal n275 : std_logic_vector (55 downto 0);
  signal n276 : std_logic_vector (55 downto 0);
  signal n277 : std_logic_vector (511 downto 0);
  signal n278 : std_logic_vector (31 downto 0);
  signal n279 : std_logic_vector (47 downto 0);
  signal n282 : std_logic_vector (47 downto 0);
  signal n283 : std_logic_vector (55 downto 0);
  signal n284 : std_logic_vector (55 downto 0);
  signal n285 : std_logic_vector (511 downto 0);
  signal n286 : std_logic_vector (31 downto 0);
  signal n287 : std_logic_vector (47 downto 0);
  signal n290 : std_logic_vector (47 downto 0);
  signal n291 : std_logic_vector (55 downto 0);
  signal n292 : std_logic_vector (55 downto 0);
  signal n293 : std_logic_vector (511 downto 0);
  signal n294 : std_logic_vector (31 downto 0);
  signal n295 : std_logic_vector (47 downto 0);
  signal n298 : std_logic_vector (47 downto 0);
  signal n299 : std_logic_vector (55 downto 0);
  signal n300 : std_logic_vector (55 downto 0);
  signal n301 : std_logic_vector (511 downto 0);
  signal n302 : std_logic_vector (31 downto 0);
  signal n303 : std_logic_vector (47 downto 0);
  signal n306 : std_logic_vector (47 downto 0);
  signal n307 : std_logic_vector (55 downto 0);
  signal n308 : std_logic_vector (55 downto 0);
  signal n309 : std_logic_vector (511 downto 0);
  signal n310 : std_logic_vector (31 downto 0);
  signal n311 : std_logic_vector (47 downto 0);
  signal n314 : std_logic_vector (47 downto 0);
  signal n315 : std_logic_vector (55 downto 0);
  signal n316 : std_logic_vector (55 downto 0);
  signal n317 : std_logic_vector (511 downto 0);
  signal n318 : std_logic_vector (31 downto 0);
  signal n319 : std_logic_vector (47 downto 0);
  signal n322 : std_logic_vector (47 downto 0);
  signal n323 : std_logic_vector (55 downto 0);
  signal n324 : std_logic_vector (55 downto 0);
  signal n325 : std_logic_vector (511 downto 0);
  signal n326 : std_logic_vector (31 downto 0);
  signal n327 : std_logic_vector (47 downto 0);
  signal n330 : std_logic_vector (47 downto 0);
  signal n331 : std_logic_vector (55 downto 0);
  signal n332 : std_logic_vector (55 downto 0);
  signal n333 : std_logic_vector (511 downto 0);
  signal n334 : std_logic_vector (31 downto 0);
  signal n335 : std_logic_vector (47 downto 0);
  signal n338 : std_logic_vector (47 downto 0);
  signal n339 : std_logic_vector (55 downto 0);
  signal n340 : std_logic_vector (55 downto 0);
  signal n342 : std_logic_vector (55 downto 0);
  signal n343 : std_logic_vector (511 downto 0);
  signal n344 : std_logic_vector (15 downto 0);
  signal n345 : std_logic_vector (511 downto 0);
  signal n348 : std_logic_vector (15 downto 0);
  signal n351 : std_logic;
  signal n359 : std_logic_vector (511 downto 0);
  signal n365 : std_logic_vector (15 downto 0);
  signal n367 : std_logic;
  signal n382 : std_logic_vector (511 downto 0) := "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
  signal n383 : std_logic_vector (15 downto 0) := "0000000000000000";
  signal n384 : std_logic := '0';
begin
  out_valid <= fir_output_valid;
  sample_out <= fir_output_sample;
  -- rtl/low_pass_fir.vhd:50:10
  delay_line <= n382; -- (isignal)
  -- rtl/low_pass_fir.vhd:53:10
  fir_output_sample <= n383; -- (isignal)
  -- rtl/low_pass_fir.vhd:54:10
  fir_output_valid <= n384; -- (isignal)
  -- rtl/low_pass_fir.vhd:77:53
  n182 <= delay_line (511 downto 480);
  -- rtl/low_pass_fir.vhd:77:53
  n184 <= delay_line (479 downto 448);
  -- rtl/low_pass_fir.vhd:77:53
  n186 <= delay_line (447 downto 416);
  -- rtl/low_pass_fir.vhd:77:53
  n188 <= delay_line (415 downto 384);
  -- rtl/low_pass_fir.vhd:77:53
  n190 <= delay_line (383 downto 352);
  -- rtl/low_pass_fir.vhd:77:53
  n192 <= delay_line (351 downto 320);
  -- rtl/low_pass_fir.vhd:77:53
  n194 <= delay_line (319 downto 288);
  -- rtl/low_pass_fir.vhd:77:53
  n196 <= delay_line (287 downto 256);
  -- rtl/low_pass_fir.vhd:77:53
  n198 <= delay_line (255 downto 224);
  -- rtl/low_pass_fir.vhd:77:53
  n200 <= delay_line (223 downto 192);
  -- rtl/low_pass_fir.vhd:77:53
  n202 <= delay_line (191 downto 160);
  -- rtl/low_pass_fir.vhd:77:53
  n204 <= delay_line (159 downto 128);
  -- rtl/low_pass_fir.vhd:77:53
  n206 <= delay_line (127 downto 96);
  -- rtl/low_pass_fir.vhd:77:53
  n208 <= delay_line (95 downto 64);
  -- rtl/low_pass_fir.vhd:77:53
  n210 <= delay_line (63 downto 32);
  -- rtl/low_pass_fir.vhd:57:14
  n211 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n212 <= n211 (511 downto 480);
  -- rtl/low_pass_fir.vhd:82:60
  n213 <= std_logic_vector (resize (signed (n212), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n216 <= std_logic_vector (resize (signed (n213) * signed'("000000000000000011111111111111111111111111111111"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n217 <= std_logic_vector (resize (signed (n216), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n219 <= std_logic_vector (unsigned'("00000000000000000000000000000000000000000000000000000000") + unsigned (n217));
  -- rtl/low_pass_fir.vhd:57:14
  n221 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n222 <= n221 (479 downto 448);
  -- rtl/low_pass_fir.vhd:82:60
  n223 <= std_logic_vector (resize (signed (n222), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n226 <= std_logic_vector (resize (signed (n223) * signed'("000000000000000011111111111111111111111111111110"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n227 <= std_logic_vector (resize (signed (n226), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n228 <= std_logic_vector (unsigned (n219) + unsigned (n227));
  -- rtl/low_pass_fir.vhd:57:14
  n229 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n230 <= n229 (447 downto 416);
  -- rtl/low_pass_fir.vhd:82:60
  n231 <= std_logic_vector (resize (signed (n230), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n234 <= std_logic_vector (resize (signed (n231) * signed'("000000000000000000000000000000000000000000000000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n235 <= std_logic_vector (resize (signed (n234), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n236 <= std_logic_vector (unsigned (n228) + unsigned (n235));
  -- rtl/low_pass_fir.vhd:57:14
  n237 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n238 <= n237 (415 downto 384);
  -- rtl/low_pass_fir.vhd:82:60
  n239 <= std_logic_vector (resize (signed (n238), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n242 <= std_logic_vector (resize (signed (n239) * signed'("000000000000000000000000000000000000000000000110"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n243 <= std_logic_vector (resize (signed (n242), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n244 <= std_logic_vector (unsigned (n236) + unsigned (n243));
  -- rtl/low_pass_fir.vhd:57:14
  n245 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n246 <= n245 (383 downto 352);
  -- rtl/low_pass_fir.vhd:82:60
  n247 <= std_logic_vector (resize (signed (n246), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n250 <= std_logic_vector (resize (signed (n247) * signed'("000000000000000000000000000000000000000000010000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n251 <= std_logic_vector (resize (signed (n250), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n252 <= std_logic_vector (unsigned (n244) + unsigned (n251));
  -- rtl/low_pass_fir.vhd:57:14
  n253 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n254 <= n253 (351 downto 320);
  -- rtl/low_pass_fir.vhd:82:60
  n255 <= std_logic_vector (resize (signed (n254), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n258 <= std_logic_vector (resize (signed (n255) * signed'("000000000000000000000000000000000000000000011100"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n259 <= std_logic_vector (resize (signed (n258), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n260 <= std_logic_vector (unsigned (n252) + unsigned (n259));
  -- rtl/low_pass_fir.vhd:57:14
  n261 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n262 <= n261 (319 downto 288);
  -- rtl/low_pass_fir.vhd:82:60
  n263 <= std_logic_vector (resize (signed (n262), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n266 <= std_logic_vector (resize (signed (n263) * signed'("000000000000000000000000000000000000000000101000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n267 <= std_logic_vector (resize (signed (n266), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n268 <= std_logic_vector (unsigned (n260) + unsigned (n267));
  -- rtl/low_pass_fir.vhd:57:14
  n269 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n270 <= n269 (287 downto 256);
  -- rtl/low_pass_fir.vhd:82:60
  n271 <= std_logic_vector (resize (signed (n270), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n274 <= std_logic_vector (resize (signed (n271) * signed'("000000000000000000000000000000000000000000101001"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n275 <= std_logic_vector (resize (signed (n274), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n276 <= std_logic_vector (unsigned (n268) + unsigned (n275));
  -- rtl/low_pass_fir.vhd:57:14
  n277 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n278 <= n277 (255 downto 224);
  -- rtl/low_pass_fir.vhd:82:60
  n279 <= std_logic_vector (resize (signed (n278), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n282 <= std_logic_vector (resize (signed (n279) * signed'("000000000000000000000000000000000000000000101001"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n283 <= std_logic_vector (resize (signed (n282), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n284 <= std_logic_vector (unsigned (n276) + unsigned (n283));
  -- rtl/low_pass_fir.vhd:57:14
  n285 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n286 <= n285 (223 downto 192);
  -- rtl/low_pass_fir.vhd:82:60
  n287 <= std_logic_vector (resize (signed (n286), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n290 <= std_logic_vector (resize (signed (n287) * signed'("000000000000000000000000000000000000000000101000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n291 <= std_logic_vector (resize (signed (n290), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n292 <= std_logic_vector (unsigned (n284) + unsigned (n291));
  -- rtl/low_pass_fir.vhd:57:14
  n293 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n294 <= n293 (191 downto 160);
  -- rtl/low_pass_fir.vhd:82:60
  n295 <= std_logic_vector (resize (signed (n294), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n298 <= std_logic_vector (resize (signed (n295) * signed'("000000000000000000000000000000000000000000011100"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n299 <= std_logic_vector (resize (signed (n298), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n300 <= std_logic_vector (unsigned (n292) + unsigned (n299));
  -- rtl/low_pass_fir.vhd:57:14
  n301 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n302 <= n301 (159 downto 128);
  -- rtl/low_pass_fir.vhd:82:60
  n303 <= std_logic_vector (resize (signed (n302), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n306 <= std_logic_vector (resize (signed (n303) * signed'("000000000000000000000000000000000000000000010000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n307 <= std_logic_vector (resize (signed (n306), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n308 <= std_logic_vector (unsigned (n300) + unsigned (n307));
  -- rtl/low_pass_fir.vhd:57:14
  n309 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n310 <= n309 (127 downto 96);
  -- rtl/low_pass_fir.vhd:82:60
  n311 <= std_logic_vector (resize (signed (n310), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n314 <= std_logic_vector (resize (signed (n311) * signed'("000000000000000000000000000000000000000000000110"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n315 <= std_logic_vector (resize (signed (n314), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n316 <= std_logic_vector (unsigned (n308) + unsigned (n315));
  -- rtl/low_pass_fir.vhd:57:14
  n317 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n318 <= n317 (95 downto 64);
  -- rtl/low_pass_fir.vhd:82:60
  n319 <= std_logic_vector (resize (signed (n318), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n322 <= std_logic_vector (resize (signed (n319) * signed'("000000000000000000000000000000000000000000000000"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n323 <= std_logic_vector (resize (signed (n322), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n324 <= std_logic_vector (unsigned (n316) + unsigned (n323));
  -- rtl/low_pass_fir.vhd:57:14
  n325 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n326 <= n325 (63 downto 32);
  -- rtl/low_pass_fir.vhd:82:60
  n327 <= std_logic_vector (resize (signed (n326), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n330 <= std_logic_vector (resize (signed (n327) * signed'("000000000000000011111111111111111111111111111110"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n331 <= std_logic_vector (resize (signed (n330), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n332 <= std_logic_vector (unsigned (n324) + unsigned (n331));
  -- rtl/low_pass_fir.vhd:57:14
  n333 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:82:48
  n334 <= n333 (31 downto 0);
  -- rtl/low_pass_fir.vhd:82:60
  n335 <= std_logic_vector (resize (signed (n334), 48));  --  sext
  -- rtl/low_pass_fir.vhd:82:60
  n338 <= std_logic_vector (resize (signed (n335) * signed'("000000000000000011111111111111111111111111111111"), 48));
  -- rtl/low_pass_fir.vhd:83:46
  n339 <= std_logic_vector (resize (signed (n338), 56));  --  sext
  -- rtl/low_pass_fir.vhd:83:44
  n340 <= std_logic_vector (unsigned (n332) + unsigned (n339));
  -- rtl/low_pass_fir.vhd:86:23
  n342 <= std_logic_vector (shift_right (signed (n340), to_integer (unsigned'("0000000000000000000000000010111"))));
  -- rtl/low_pass_fir.vhd:57:14
  n343 <= sample_in & n182 & n184 & n186 & n188 & n190 & n192 & n194 & n196 & n198 & n200 & n202 & n204 & n206 & n208 & n210;
  -- rtl/low_pass_fir.vhd:91:32
  n344 <= n342 (15 downto 0);  --  trunc
  -- rtl/low_pass_fir.vhd:72:9
  n345 <= delay_line when in_valid = '0' else n343;
  -- rtl/low_pass_fir.vhd:72:9
  n348 <= fir_output_sample when in_valid = '0' else n344;
  -- rtl/low_pass_fir.vhd:72:9
  n351 <= '0' when in_valid = '0' else '1';
  -- rtl/low_pass_fir.vhd:63:7
  n359 <= n345 when rst = '0' else "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
  -- rtl/low_pass_fir.vhd:63:7
  n365 <= n348 when rst = '0' else "0000000000000000";
  -- rtl/low_pass_fir.vhd:63:7
  n367 <= n351 when rst = '0' else '0';
  -- rtl/low_pass_fir.vhd:62:5
  process (clk)
  begin
    if rising_edge (clk) then
      n382 <= n359;
    end if;
  end process;
  -- rtl/low_pass_fir.vhd:62:5
  process (clk)
  begin
    if rising_edge (clk) then
      n383 <= n365;
    end if;
  end process;
  -- rtl/low_pass_fir.vhd:62:5
  process (clk)
  begin
    if rising_edge (clk) then
      n384 <= n367;
    end if;
  end process;
end rtl;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mixer_Brtl is
  port (
    adc_sample : in std_logic_vector (15 downto 0);
    nco_sin : in std_logic_vector (15 downto 0);
    nco_cos : in std_logic_vector (15 downto 0);
    i_mixed : out std_logic_vector (31 downto 0);
    q_mixed : out std_logic_vector (31 downto 0));
end entity mixer_Brtl;

architecture rtl of mixer_Brtl is
  signal neg_nco_sin : std_logic_vector (15 downto 0);
  signal i_product : std_logic_vector (31 downto 0);
  signal q_product : std_logic_vector (31 downto 0);
  signal n160 : std_logic_vector (15 downto 0);
  signal n161 : std_logic_vector (31 downto 0);
  signal n162 : std_logic_vector (31 downto 0);
  signal n163 : std_logic_vector (31 downto 0);
  signal n164 : std_logic_vector (31 downto 0);
  signal n165 : std_logic_vector (31 downto 0);
  signal n166 : std_logic_vector (31 downto 0);
begin
  i_mixed <= i_product;
  q_mixed <= q_product;
  -- rtl/mixer.vhd:19:10
  neg_nco_sin <= n160; -- (signal)
  -- rtl/mixer.vhd:20:10
  i_product <= n163; -- (signal)
  -- rtl/mixer.vhd:21:10
  q_product <= n166; -- (signal)
  -- rtl/mixer.vhd:23:18
  n160 <= std_logic_vector(-signed (nco_sin));
  -- rtl/mixer.vhd:24:29
  n161 <= std_logic_vector (resize (signed (adc_sample), 32));  --  sext
  -- rtl/mixer.vhd:24:29
  n162 <= std_logic_vector (resize (signed (nco_cos), 32));  --  sext
  -- rtl/mixer.vhd:24:29
  n163 <= std_logic_vector (resize (signed (n161) * signed (n162), 32));
  -- rtl/mixer.vhd:25:29
  n164 <= std_logic_vector (resize (signed (adc_sample), 32));  --  sext
  -- rtl/mixer.vhd:25:29
  n165 <= std_logic_vector (resize (signed (neg_nco_sin), 32));  --  sext
  -- rtl/mixer.vhd:25:29
  n166 <= std_logic_vector (resize (signed (n164) * signed (n165), 32));
end rtl;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity nco_Brtl is
  port (
    clk : in std_logic;
    rst : in std_logic;
    phase_inc : in std_logic_vector (23 downto 0);
    sin_out : out std_logic_vector (15 downto 0);
    cos_out : out std_logic_vector (15 downto 0));
end entity nco_Brtl;

architecture rtl of nco_Brtl is
  signal phase_acc : std_logic_vector (23 downto 0);
  signal lut_addr : std_logic_vector (7 downto 0);
  signal cos_lut_addr : std_logic_vector (7 downto 0);
  signal sin_lut_sample : std_logic_vector (15 downto 0);
  signal cos_lut_sample : std_logic_vector (15 downto 0);
  signal n39 : std_logic_vector (23 downto 0);
  signal n41 : std_logic_vector (23 downto 0);
  signal n44 : std_logic_vector (7 downto 0);
  signal n46 : std_logic_vector (7 downto 0);
  signal n56 : std_logic_vector (31 downto 0);
  signal n58 : std_logic;
  signal n59 : std_logic_vector (31 downto 0);
  signal n61 : std_logic_vector (31 downto 0);
  signal n63 : std_logic_vector (31 downto 0);
  signal n64 : std_logic_vector (15 downto 0);
  signal n65 : std_logic_vector (31 downto 0);
  signal n67 : std_logic;
  signal n68 : std_logic_vector (31 downto 0);
  signal n70 : std_logic_vector (31 downto 0);
  signal n72 : std_logic_vector (31 downto 0);
  signal n74 : std_logic_vector (31 downto 0);
  signal n75 : std_logic_vector (15 downto 0);
  signal n76 : std_logic_vector (31 downto 0);
  signal n78 : std_logic;
  signal n79 : std_logic_vector (31 downto 0);
  signal n81 : std_logic_vector (31 downto 0);
  signal n83 : std_logic_vector (31 downto 0);
  signal n85 : std_logic_vector (31 downto 0);
  signal n86 : std_logic_vector (31 downto 0);
  signal n87 : std_logic_vector (15 downto 0);
  signal n88 : std_logic_vector (31 downto 0);
  signal n90 : std_logic_vector (31 downto 0);
  signal n92 : std_logic_vector (31 downto 0);
  signal n94 : std_logic_vector (31 downto 0);
  signal n95 : std_logic_vector (31 downto 0);
  signal n96 : std_logic_vector (15 downto 0);
  signal n97 : std_logic_vector (15 downto 0);
  signal n98 : std_logic_vector (15 downto 0);
  signal n99 : std_logic_vector (15 downto 0);
  signal n111 : std_logic_vector (31 downto 0);
  signal n113 : std_logic;
  signal n114 : std_logic_vector (31 downto 0);
  signal n116 : std_logic_vector (31 downto 0);
  signal n118 : std_logic_vector (31 downto 0);
  signal n119 : std_logic_vector (15 downto 0);
  signal n120 : std_logic_vector (31 downto 0);
  signal n122 : std_logic;
  signal n123 : std_logic_vector (31 downto 0);
  signal n125 : std_logic_vector (31 downto 0);
  signal n127 : std_logic_vector (31 downto 0);
  signal n129 : std_logic_vector (31 downto 0);
  signal n130 : std_logic_vector (15 downto 0);
  signal n131 : std_logic_vector (31 downto 0);
  signal n133 : std_logic;
  signal n134 : std_logic_vector (31 downto 0);
  signal n136 : std_logic_vector (31 downto 0);
  signal n138 : std_logic_vector (31 downto 0);
  signal n140 : std_logic_vector (31 downto 0);
  signal n141 : std_logic_vector (31 downto 0);
  signal n142 : std_logic_vector (15 downto 0);
  signal n143 : std_logic_vector (31 downto 0);
  signal n145 : std_logic_vector (31 downto 0);
  signal n147 : std_logic_vector (31 downto 0);
  signal n149 : std_logic_vector (31 downto 0);
  signal n150 : std_logic_vector (31 downto 0);
  signal n151 : std_logic_vector (15 downto 0);
  signal n152 : std_logic_vector (15 downto 0);
  signal n153 : std_logic_vector (15 downto 0);
  signal n154 : std_logic_vector (15 downto 0);
  signal n157 : std_logic_vector (23 downto 0) := "000000000000000000000000";
begin
  sin_out <= sin_lut_sample;
  cos_out <= cos_lut_sample;
  -- rtl/nco.vhd:25:10
  phase_acc <= n157; -- (isignal)
  -- rtl/nco.vhd:26:10
  lut_addr <= n44; -- (isignal)
  -- rtl/nco.vhd:27:10
  cos_lut_addr <= n46; -- (isignal)
  -- rtl/nco.vhd:28:10
  sin_lut_sample <= n99; -- (isignal)
  -- rtl/nco.vhd:29:10
  cos_lut_sample <= n154; -- (isignal)
  -- rtl/nco.vhd:58:32
  n39 <= std_logic_vector (unsigned (phase_acc) + unsigned (phase_inc));
  -- rtl/nco.vhd:55:7
  n41 <= n39 when rst = '0' else "000000000000000000000000";
  -- rtl/nco.vhd:63:30
  n44 <= phase_acc (23 downto 16);
  -- rtl/nco.vhd:64:30
  n46 <= std_logic_vector (unsigned (lut_addr) + unsigned'("01000000"));
  -- rtl/nco.vhd:39:15
  n56 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:39:15
  n58 <= '1' when signed (n56) < signed'("00000000000000000000000001000000") else '0';
  -- rtl/nco.vhd:40:24
  n59 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:40:24
  n61 <= std_logic_vector (resize (signed (n59) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:40:36
  n63 <= std_logic_vector (signed (n61) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:40:7
  n64 <= n63 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:41:18
  n65 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:41:18
  n67 <= '1' when signed (n65) < signed'("00000000000000000000000010000000") else '0';
  -- rtl/nco.vhd:42:29
  n68 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:42:29
  n70 <= std_logic_vector (unsigned'("00000000000000000000000010000000") - unsigned (n68));
  -- rtl/nco.vhd:42:39
  n72 <= std_logic_vector (resize (signed (n70) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:42:51
  n74 <= std_logic_vector (signed (n72) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:42:7
  n75 <= n74 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:43:18
  n76 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:43:18
  n78 <= '1' when signed (n76) < signed'("00000000000000000000000011000000") else '0';
  -- rtl/nco.vhd:44:27
  n79 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:44:27
  n81 <= std_logic_vector (unsigned (n79) - unsigned'("00000000000000000000000010000000"));
  -- rtl/nco.vhd:44:41
  n83 <= std_logic_vector (resize (signed (n81) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:44:53
  n85 <= std_logic_vector (signed (n83) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:44:16
  n86 <= std_logic_vector(-signed (n85));
  -- rtl/nco.vhd:44:7
  n87 <= n86 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:46:29
  n88 <= "000000000000000000000000" & lut_addr;  --  uext
  -- rtl/nco.vhd:46:29
  n90 <= std_logic_vector (unsigned'("00000000000000000000000100000000") - unsigned (n88));
  -- rtl/nco.vhd:46:39
  n92 <= std_logic_vector (resize (signed (n90) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:46:51
  n94 <= std_logic_vector (signed (n92) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:46:16
  n95 <= std_logic_vector(-signed (n94));
  -- rtl/nco.vhd:46:7
  n96 <= n95 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:43:5
  n97 <= n96 when n78 = '0' else n87;
  -- rtl/nco.vhd:41:5
  n98 <= n97 when n67 = '0' else n75;
  -- rtl/nco.vhd:39:5
  n99 <= n98 when n58 = '0' else n64;
  -- rtl/nco.vhd:39:15
  n111 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:39:15
  n113 <= '1' when signed (n111) < signed'("00000000000000000000000001000000") else '0';
  -- rtl/nco.vhd:40:24
  n114 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:40:24
  n116 <= std_logic_vector (resize (signed (n114) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:40:36
  n118 <= std_logic_vector (signed (n116) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:40:7
  n119 <= n118 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:41:18
  n120 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:41:18
  n122 <= '1' when signed (n120) < signed'("00000000000000000000000010000000") else '0';
  -- rtl/nco.vhd:42:29
  n123 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:42:29
  n125 <= std_logic_vector (unsigned'("00000000000000000000000010000000") - unsigned (n123));
  -- rtl/nco.vhd:42:39
  n127 <= std_logic_vector (resize (signed (n125) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:42:51
  n129 <= std_logic_vector (signed (n127) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:42:7
  n130 <= n129 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:43:18
  n131 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:43:18
  n133 <= '1' when signed (n131) < signed'("00000000000000000000000011000000") else '0';
  -- rtl/nco.vhd:44:27
  n134 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:44:27
  n136 <= std_logic_vector (unsigned (n134) - unsigned'("00000000000000000000000010000000"));
  -- rtl/nco.vhd:44:41
  n138 <= std_logic_vector (resize (signed (n136) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:44:53
  n140 <= std_logic_vector (signed (n138) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:44:16
  n141 <= std_logic_vector(-signed (n140));
  -- rtl/nco.vhd:44:7
  n142 <= n141 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:46:29
  n143 <= "000000000000000000000000" & cos_lut_addr;  --  uext
  -- rtl/nco.vhd:46:29
  n145 <= std_logic_vector (unsigned'("00000000000000000000000100000000") - unsigned (n143));
  -- rtl/nco.vhd:46:39
  n147 <= std_logic_vector (resize (signed (n145) * signed'("00000000000000000111111111111111"), 32));
  -- rtl/nco.vhd:46:51
  n149 <= std_logic_vector (signed (n147) / signed'("00000000000000000000000001000000"));
  -- rtl/nco.vhd:46:16
  n150 <= std_logic_vector(-signed (n149));
  -- rtl/nco.vhd:46:7
  n151 <= n150 (15 downto 0);  --  trunc
  -- rtl/nco.vhd:43:5
  n152 <= n151 when n133 = '0' else n142;
  -- rtl/nco.vhd:41:5
  n153 <= n152 when n122 = '0' else n130;
  -- rtl/nco.vhd:39:5
  n154 <= n153 when n113 = '0' else n119;
  -- rtl/nco.vhd:54:5
  process (clk)
  begin
    if rising_edge (clk) then
      n157 <= n41;
    end if;
  end process;
end rtl;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture rtl of sdr_downsampler_top is
  signal wrap_clk: std_logic;
  signal wrap_rst: std_logic;
  signal wrap_adc_valid: std_logic;
  subtype typ_wrap_adc_sample is std_logic_vector (15 downto 0);
  signal wrap_adc_sample: typ_wrap_adc_sample;
  subtype typ_wrap_phase_inc is std_logic_vector (23 downto 0);
  signal wrap_phase_inc: typ_wrap_phase_inc;
  signal wrap_out_valid: std_logic;
  subtype typ_wrap_i_out is std_logic_vector (15 downto 0);
  signal wrap_i_out: typ_wrap_i_out;
  subtype typ_wrap_q_out is std_logic_vector (15 downto 0);
  signal wrap_q_out: typ_wrap_q_out;
  signal nco_sin_sample : std_logic_vector (15 downto 0);
  signal nco_cos_sample : std_logic_vector (15 downto 0);
  signal mixer_i_sample : std_logic_vector (31 downto 0);
  signal mixer_q_sample : std_logic_vector (31 downto 0);
  signal fir_i_valid : std_logic;
  signal fir_q_valid : std_logic;
  signal fir_i_sample : std_logic_vector (15 downto 0);
  signal fir_q_sample : std_logic_vector (15 downto 0);
  signal decim_i_valid : std_logic;
  signal decim_q_valid : std_logic;
  signal decim_i_sample : std_logic_vector (15 downto 0);
  signal decim_q_sample : std_logic_vector (15 downto 0);
  signal combined_out_valid : std_logic;
  signal \u_nco.sin_out\ : std_logic_vector (15 downto 0);
  signal \u_nco.cos_out\ : std_logic_vector (15 downto 0);
  signal \u_mixer.i_mixed\ : std_logic_vector (31 downto 0);
  signal \u_mixer.q_mixed\ : std_logic_vector (31 downto 0);
  signal \u_fir_i.out_valid\ : std_logic;
  signal \u_fir_i.sample_out\ : std_logic_vector (15 downto 0);
  signal \u_fir_q.out_valid\ : std_logic;
  signal \u_fir_q.sample_out\ : std_logic_vector (15 downto 0);
  signal \u_decimator_i.out_valid\ : std_logic;
  signal \u_decimator_i.sample_out\ : std_logic_vector (15 downto 0);
  signal \u_decimator_q.out_valid\ : std_logic;
  signal \u_decimator_q.sample_out\ : std_logic_vector (15 downto 0);
  signal n28 : std_logic;
begin
  wrap_clk <= clk;
  wrap_rst <= rst;
  wrap_adc_valid <= adc_valid;
  wrap_adc_sample <= typ_wrap_adc_sample(adc_sample);
  wrap_phase_inc <= typ_wrap_phase_inc(phase_inc);
  out_valid <= wrap_out_valid;
  i_out <= sample_t(wrap_i_out);
  q_out <= sample_t(wrap_q_out);
  wrap_out_valid <= combined_out_valid;
  wrap_i_out <= decim_i_sample;
  wrap_q_out <= decim_q_sample;
  -- rtl/sdr_downsampler_top.vhd:25:10
  nco_sin_sample <= \u_nco.sin_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:26:10
  nco_cos_sample <= \u_nco.cos_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:28:10
  mixer_i_sample <= \u_mixer.i_mixed\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:29:10
  mixer_q_sample <= \u_mixer.q_mixed\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:31:10
  fir_i_valid <= \u_fir_i.out_valid\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:32:10
  fir_q_valid <= \u_fir_q.out_valid\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:33:10
  fir_i_sample <= \u_fir_i.sample_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:34:10
  fir_q_sample <= \u_fir_q.sample_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:36:10
  decim_i_valid <= \u_decimator_i.out_valid\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:37:10
  decim_q_valid <= \u_decimator_q.out_valid\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:38:10
  decim_i_sample <= \u_decimator_i.sample_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:39:10
  decim_q_sample <= \u_decimator_q.sample_out\; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:40:10
  combined_out_valid <= n28; -- (isignal)
  -- rtl/sdr_downsampler_top.vhd:42:3
  u_nco : entity work.nco_Brtl port map (
    clk => wrap_clk,
    rst => wrap_rst,
    phase_inc => wrap_phase_inc,
    sin_out => \u_nco.sin_out\,
    cos_out => \u_nco.cos_out\);
  -- rtl/sdr_downsampler_top.vhd:51:3
  u_mixer : entity work.mixer_Brtl port map (
    adc_sample => wrap_adc_sample,
    nco_sin => nco_sin_sample,
    nco_cos => nco_cos_sample,
    i_mixed => \u_mixer.i_mixed\,
    q_mixed => \u_mixer.q_mixed\);
  -- rtl/sdr_downsampler_top.vhd:60:3
  u_fir_i : entity work.low_pass_fir_Brtl port map (
    clk => wrap_clk,
    rst => wrap_rst,
    in_valid => wrap_adc_valid,
    sample_in => mixer_i_sample,
    out_valid => \u_fir_i.out_valid\,
    sample_out => \u_fir_i.sample_out\);
  -- rtl/sdr_downsampler_top.vhd:70:3
  u_fir_q : entity work.low_pass_fir_Brtl port map (
    clk => wrap_clk,
    rst => wrap_rst,
    in_valid => wrap_adc_valid,
    sample_in => mixer_q_sample,
    out_valid => \u_fir_q.out_valid\,
    sample_out => \u_fir_q.sample_out\);
  -- rtl/sdr_downsampler_top.vhd:80:3
  u_decimator_i : entity work.decimator_Brtl port map (
    clk => wrap_clk,
    rst => wrap_rst,
    in_valid => fir_i_valid,
    sample_in => fir_i_sample,
    out_valid => \u_decimator_i.out_valid\,
    sample_out => \u_decimator_i.sample_out\);
  -- rtl/sdr_downsampler_top.vhd:90:3
  u_decimator_q : entity work.decimator_Brtl port map (
    clk => wrap_clk,
    rst => wrap_rst,
    in_valid => fir_q_valid,
    sample_in => fir_q_sample,
    out_valid => \u_decimator_q.out_valid\,
    sample_out => \u_decimator_q.sample_out\);
  -- rtl/sdr_downsampler_top.vhd:100:39
  n28 <= decim_i_valid and decim_q_valid;
end rtl;
