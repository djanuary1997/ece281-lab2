----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/23/2026 04:03:52 PM
-- Design Name: 
-- Module Name: sevenseg_decoder - Behavioral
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

entity sevenseg_decoder is
    Port ( i_Hex : in STD_LOGIC_VECTOR (3 downto 0); -- this i_Hex represents the D3D2D1D0 you put in for a digit or letter
           o_seg_n : out STD_LOGIC_VECTOR (6 downto 0)); -- this o_seg_n represents the segments that will output based on the digit or letter you input
end sevenseg_decoder;

architecture Behavioral of sevenseg_decoder is

-- 1 represents the segment being off, and 0 represents the segment being on
-- Placing a 0 on a segment will cause it to light up, while a 1 will keep the segment dark, called "active low"
-- need to put a "not" to ensure you have "active low" configuration
begin
    with i_Hex select
        -- recall that because this is active low, 0 represents on, and 1 represents off
        o_seg_n <= not "1111110" when "0000", -- represents 0: all segments off except segment G
                   not "0110000" when "0001", -- represents 1: all segments on except segments B & C
                   not "1101101" when "0010", -- represents 2: all segments off except segments C & F
                   not "1111001" when "0011",
                   not "0110011" when "0100",
                   not "1011011" when "0101",
                   not "1011111" when "0110",
                   not "1110000" when "0111",
                   not "1111111" when "1000",
                   not "1110011" when "1001",
                   not "1110111" when "1010",
                   not "0011111" when "1011",
                   not "0001101" when "1100",
                   not "0111101" when "1101",
                   not "1001111" when "1110",
                   not "1000111" when "1111",
                   not "0000000" when others;
end Behavioral;
