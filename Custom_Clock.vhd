--custom counter/clock
-- 50Mhz -> 1Hz
LIBRARY ieee ;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY Custom_Clock IS
	PORT(in_freq, rst : IN STD_LOGIC;
		  out_freq : OUT STD_LOGIC);
END Custom_Clock;

ARCHITECTURE Behavior_CC OF Custom_Clock IS
SIGNAL counter : unsigned(26 DOWNTO 0);
BEGIN
 PROCESS(in_freq)
 BEGIN
  IF rising_edge(in_freq) then
	IF rst = '1' then
		counter <= (OTHERS => '0');
	ELSE
		IF counter = 49_999_999 then
			out_freq <= '1';
			counter <= (OTHERS => '0');
		ELSE
		counter <= counter + 1;
		out_freq <= '0';
		END IF;
	END IF;
 END PROCESS;
END Behavior_CC

