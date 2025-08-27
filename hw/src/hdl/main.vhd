library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

entity main is
	Port(
		sysclk		: in std_logic;
		led5_b		: out std_logic
    );
end main;

architecture Behavioral of main is
signal  status      : std_logic:= '0';
signal  state       : integer range 0 to 125000000:= 0;

begin

led5_b <= status;

process(sysclk)
begin
    if rising_edge(sysclk) then
		case state is
			when 62500000 =>
				status <= not status;
				state <= 0;
			when others =>
				state <= state + 1;
		end case;
    end if;
end process;

end Behavioral;