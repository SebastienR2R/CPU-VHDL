LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_romfetch IS
END testbench_romfetch;

ARCHITECTURE tb OF testbench_romfetch IS

    COMPONENT rom
        PORT(
        clk         : in std_logic;
        rst         : in std_logic; 
        PC_out      : in std_logic_vector(7 downto 0);
        instruction : out std_logic_vector(15 downto 0)
        );
    END COMPONENT;

    COMPONENT fetch
        PORT(
            fetch_en :	in std_logic;
			clk		:	in std_logic;
			rst		:	in std_logic;
			PC_load	:	in std_logic;
			PC_Jump	:	in std_logic_vector(7 downto 0);
			PC_out	:	out std_logic_vector(7 downto 0)
        );
    END COMPONENT;

    COMPONENT clk_divider
        PORT(
            clk : in std_logic;
            rst : in std_logic;
            fetch_en : out std_logic
        );
    END COMPONENT;

    SIGNAL clk         : std_logic;
    SIGNAL rst         : std_logic;
    SIGNAL PC_out      : std_logic_vector(7 downto 0);
    SIGNAL PC_load     : std_logic;
    SIGNAL PC_Jump     : std_logic_vector(7 downto 0);
    SIGNAL instruction : std_logic_vector(15 downto 0); 
    SIGNAL fetch_en : std_logic; 
    

BEGIN

    clk_divider_inst : clk_divider
        PORT MAP (
            clk => clk,
            rst => rst, 
            fetch_en => fetch_en
        );

    fetch_inst : fetch
        PORT MAP (
            clk => clk,
            rst => rst, 
            PC_load => PC_load,
            PC_jump => PC_jump,
            PC_out => PC_out,
	    fetch_en => fetch_en

        );

    rom_inst : rom
        PORT MAP (
           clk => clk,
           rst => rst,
           PC_out => PC_out,
           instruction => instruction 
        );

    clk_process : process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    stim_proc : process
    begin
        rst <= '1';
	    PC_load <= '0';
   	    PC_Jump <= (others => '0');
        wait for 20 ns;
        rst <= '0';

        
        wait;
    end process;

END tb;

