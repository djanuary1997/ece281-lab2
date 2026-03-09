----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/23/2026 06:02:32 PM
-- Design Name: 
-- Module Name: sevenseg_decoder_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity sevenseg_decoder_tb is
--  Port ( );
end sevenseg_decoder_tb;

architecture Behavioral of sevenseg_decoder_tb is
    component sevenseg_decoder is
    port (
           i_Hex : in STD_LOGIC_VECTOR (3 downto 0);
           o_seg_n : out STD_LOGIC_VECTOR (6 downto 0) 
    );
    end component sevenseg_decoder;
    
    -- recall that signals can be used as connections to inputs and outputs both inside
    -- and outside entities/blackbox
    signal w_hex : STD_LOGIC_VECTOR (3 downto 0);
    signal w_seg_n : STD_LOGIC_VECTOR (6 downto 0);

begin
    sevenseg_decoder_uut: sevenseg_decoder port map (
        -- here we are associating/linking the 4 input values to the signals
        i_Hex => w_hex,
        -- here we are associating/linking the 7 output values (segments) to the signals
        o_seg_n => w_seg_n
    );
    
    test_process: process 
    begin 
        -- recall that these are hex representations
        -- e.g. x"0" is equivalent to "0000"
        w_hex <= x"0"; wait for 10 ns;
            assert(w_seg_n = not "1111110") report "bad with 0" severity failure;
        -- x"1" is equivalent to "0001"
        w_hex <= x"1"; wait for 10 ns;
            assert(w_seg_n = not "0110000") report "bad with 1" severity failure;
        w_hex <= x"2"; wait for 10 ns;
            assert(w_seg_n = not "1101101") report "bad with 2" severity failure;
        w_hex <= x"3"; wait for 10 ns;
            assert(w_seg_n = not "1111001") report "bad with 3" severity failure;
        w_hex <= x"4"; wait for 10 ns;
            assert(w_seg_n = not "0110011") report "bad with 4" severity failure;
        w_hex <= x"5"; wait for 10 ns;
            assert(w_seg_n = not "1011011") report "bad with 5" severity failure;
        w_hex <= x"6"; wait for 10 ns;
            assert(w_seg_n = not "1011111") report "bad with 6" severity failure;
        w_hex <= x"7"; wait for 10 ns;
            assert(w_seg_n = not "1110000") report "bad with 7" severity failure;     
        w_hex <= x"8"; wait for 10 ns;
            assert(w_seg_n = not "1111111") report "bad with 8" severity failure;    
        w_hex <= x"9"; wait for 10 ns;
            assert(w_seg_n = not "1110011") report "bad with 9" severity failure;   
        w_hex <= x"A"; wait for 10 ns;
            assert(w_seg_n = not "1110111") report "bad with A" severity failure;  
        w_hex <= x"B"; wait for 10 ns;
            assert(w_seg_n = not "0011111") report "bad with B" severity failure;
        w_hex <= x"C"; wait for 10 ns;
            assert(w_seg_n = not "0001101") report "bad with C" severity failure;      
        w_hex <= x"D"; wait for 10 ns;
            assert(w_seg_n = not "0111101") report "bad with D" severity failure;     
        w_hex <= x"E"; wait for 10 ns;
            assert(w_seg_n = not "1001111") report "bad with E" severity failure;  
        w_hex <= x"F"; wait for 10 ns;
            assert(w_seg_n = not "1000111") report "bad with F" severity failure;                                                                                                     
    end process; 
end Behavioral;
