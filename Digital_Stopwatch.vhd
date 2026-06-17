--main function
LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
ENTITY Digital_Stopwatch IS
	PORT(start, stop, reset, clk : IN STD_LOGIC ;
			HEX0, HEX1 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
END Digital_Stopwatch ;

ARCHITECTURE LogicFunction OF Digital_Stopwatch IS
	BEGIN
	--todo
END LogicFunction ;