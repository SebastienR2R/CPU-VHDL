library ieee;

use IEEE.STD_LOGIC_1164.ALL;
Use ieee.numeric_std.all ;


entity fetch is
	port(
			fetch_en :	in std_logic;
			clk		 :	in std_logic;
			rst		 :	in std_logic;
			PC_load	 :	in std_logic;
			PC_Jump	 :	in std_logic_vector(7 downto 0);
			PC_out	 :	out std_logic_vector(7 downto 0)
);
end fetch;


architecture fetch_a of fetch is

signal PC_counter: std_logic_vector(7 downto 0);

Begin


Process (clk, rst)


begin

	
	if rst='1' then
	
		PC_counter<= (others=>'0');
	
	else
	
		If rising_edge(clk) then
			if fetch_en='1' then
			
				If PC_Load='0' then
				
					PC_counter<=std_logic_vector(unsigned(PC_counter)+1);
				
				else
				
					PC_counter<=PC_Jump;
					
			end if;
				
			end if;
			
		end if;
		
	end if;
	
end Process;


PC_out <= PC_counter;


end Architecture fetch_a;

	
			
	