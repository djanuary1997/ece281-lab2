--+----------------------------------------------------------------------------
--| 
--| COPYRIGHT 2025 United States Air Force Academy All rights reserved.
--| 
--| United States Air Force Academy     __  _______ ___    _________ 
--| Dept of Electrical &               / / / / ___//   |  / ____/   |
--| Computer Engineering              / / / /\__ \/ /| | / /_  / /| |
--| 2354 Fairchild Drive Ste 2F6     / /_/ /___/ / ___ |/ __/ / ___ |
--| USAF Academy, CO 80840           \____//____/_/  |_/_/   /_/  |_|
--| 
--| ---------------------------------------------------------------------------
--|
--| FILENAME      : top_basys3.vhd
--| AUTHOR(S)     : Capt Phillip Warner & Capt Brian Yarbrough
--| CREATED       : 01/22/2018 Last modified 02/18/2025
--| DESCRIPTION   : This file implements the top level module for a BASYS 3 to utilize 
--|					a seven-segment decoder for displaying hex values on seven-segment 
--|					displays (7SD) according to 4-bit inputs provided by switches.
--|
--|					Inputs:  sw (3:0)  --> 4-bit signal to deternmine 7SD value to be diplayed
--|							 btnC	   --> activate 7SD
--|
--|					Output:  seg (6:0) --> 7-bit signal to activate the individual segments (active low)
--|							 an (3:0)  --> 4-bit signal to control which display turns on (active low)
--|
--|
--+----------------------------------------------------------------------------
--|
--| REQUIRED FILES :
--|
--|    Libraries : ieee
--|    Packages  : std_logic_1164, numeric_std
--|    Files     : sevenSegDecoder.vhd
--|
--+----------------------------------------------------------------------------
--|
--| NAMING CONVENSIONS :
--|
--|    xb_<port name>           = off-chip bidirectional port ( _pads file )
--|    xi_<port name>           = off-chip input port         ( _pads file )
--|    xo_<port name>           = off-chip output port        ( _pads file )
--|    b_<port name>            = on-chip bidirectional port
--|    i_<port name>            = on-chip input port
--|    o_<port name>            = on-chip output port
--|    c_<signal name>          = combinatorial signal
--|    f_<signal name>          = synchronous signal
--|    ff_<signal name>         = pipeline stage (ff_, fff_, etc.)
--|    <signal name>_n          = active low signal
--|    w_<signal name>          = top level wiring signal
--|    g_<generic name>         = generic
--|    k_<constant name>        = constant
--|    v_<variable name>        = variable
--|    sm_<state machine type>  = state machine type definition
--|    s_<signal name>          = state name
--|
--+----------------------------------------------------------------------------
library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;


entity top_basys3 is
	port(
		-- 7-segment display segments (cathodes CG ... CA)
		seg		:	out std_logic_vector(6 downto 0);  -- seg(6) = CG, seg(0) = CA

		-- 7-segment display active-low enables (anodes)
		an      :	out std_logic_vector(3 downto 0);

		-- Switches
		sw		:	in  std_logic_vector(3 downto 0);
		
		-- Buttons
		btnC	:	in	std_logic

	);
end top_basys3;

architecture top_basys3_arch of top_basys3 is 
	
  -- declare the component of your top-level design
component sevenseg_decoder is
    port ( i_Hex : in STD_LOGIC_VECTOR (3 downto 0);
           o_seg_n : out STD_LOGIC_VECTOR (6 downto 0)
    );
    end component sevenseg_decoder;

  -- create wire to connect button to 7SD enable (active-low)
signal w_7SD_EN_n : std_logic ;
  
begin
	-- PORT MAPS ----------------------------------------

	--	Port map: wire your component up to the switches and seven-segment display cathodes
	-----------------------------------------------------	
	sevenseg_decoder_inst: sevenseg_decoder
	port map(
	   i_Hex => sw,
	   o_seg_n => seg
--	   -- D0 (represented by sw0) is wired to i_Hex(0) as LSB
--	   i_Hex(0) => sw(0),
--	   i_Hex(1) => sw(1),
--	   i_Hex(2) => sw(2),
--	   -- D3 (represented by sw3) is wired to i_Hex(3) as MSB
--	   i_Hex(3) => sw(3),
	   
--	   o_seg_n(0) => seg(6), -- this maps segment A (w/c is our seg(6)) to seg(0) w/c is the LSB on the FPGA board  		   
--	   o_seg_n(1) => seg(5), -- this maps segment B (w/c is our seg(5)) to seg(1) w/c is the second LSB on the FPGA board
--	   o_seg_n(2) => seg(4), -- this maps segment C (w/c is our seg(4)) to seg(2) w/c is the third LSB on the FPGA board
--	   o_seg_n(3) => seg(3), -- this maps segment D (w/c is our seg(3)) to seg(3) w/c is the fourth LSB on the FPGA board
--	   o_seg_n(4) => seg(2), -- this maps segment E (w/c is our seg(2)) to seg(4) w/c is the third MSB on the FPGA board
--	   o_seg_n(5) => seg(1), -- this maps segment F (w/c is our seg(1)) to seg(5) w/c is the second MSB on the FPGA board
--	   o_seg_n(6) => seg(0) -- this maps segment G (w/c is our seg(0)) to seg(6) w/c is the MSB on the FPGA board
	);
	
	-- CONCURRENT STATEMENTS ----------------------------
	
	-- wire up active-low 7SD anode (active low) to button (active-high)
    w_7SD_EN_n  <= not btnC;

	-- display 7SD 0 only when button pushed
	-- other 7SD are kept off
	 an  <= (0 => w_7SD_EN_n, others => '1');
    
--	-- display 7SD 0 only when button pushed
--	-- other 7SD are kept off
--    an(0)   <= not btnC;
--    -- make anodes 1 - 3 "1" since we aren't using them
--    an(1)   <= '1';
--    an(2)   <= '1';
--    an(3)   <= '1';
	-----------------------------------------------------
	
end top_basys3_arch;
