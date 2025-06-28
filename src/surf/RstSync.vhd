-------------------------------------------------------------------------------
-- Company    : SLAC National Accelerator Laboratory
-------------------------------------------------------------------------------
-- Description: Synchronizes the trailing edge of an asynchronous reset to a
--              given clock.
-------------------------------------------------------------------------------
-- Note: Using "std_logic" instead of "sl" for generics due to issues with
--       SystemVerilog handling VHDL subtype on generics properly
-------------------------------------------------------------------------------
-- This file is part of 'SLAC Firmware Standard Library'.
-- It is subject to the license terms in the LICENSE.txt file found in the
-- top-level directory of this distribution and at:
--    https://confluence.slac.stanford.edu/display/ppareg/LICENSE.html.
-- No part of 'SLAC Firmware Standard Library', including this file,
-- may be copied, modified, propagated, or distributed except according to
-- the terms contained in the LICENSE.txt file.
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

library surf;
use surf.StdRtlPkg.all;

entity RstSync is
   generic (
      TPD_G           : time                             := 1 ns;  -- Simulation FF output delay
      RST_POLARITY_G  : std_logic                        := '1';   -- 0 for active low rst, 1 for high
      RELEASE_DELAY_G : integer range 3 to positive'high := 3);    -- Sync stages
   port (
      clk      : in  sl;
      asyncRst : in  sl;
      syncRst  : out sl);
end RstSync;

architecture rtl of RstSync is
   signal syncVecInt : slv(RELEASE_DELAY_G-1 downto 0);
begin

   -- Final stage does not have async constraints applied, can be duplicated to ease timing
   OUT_REG : process (asyncRst, clk) is
   begin
      if (asyncRst = RST_POLARITY_G) then
         syncRst    <= RST_POLARITY_G after TPD_G;
         syncVecInt <= (others => RST_POLARITY_G);
      elsif (rising_edge(clk)) then
         syncVecInt <= syncVecInt(syncVecInt'high-1 downto 0) & not(RST_POLARITY_G);
         syncRst    <= syncVecInt(syncVecInt'high);
      end if;
   end process OUT_REG;

end rtl;
