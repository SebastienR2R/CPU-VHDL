LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_alu IS
END testbench_alu;

ARCHITECTURE tb OF testbench_alu IS

    
    COMPONENT alu
        PORT(
            A : in signed(7 downto 0);
            B : in signed(7 downto 0);
            Commande_alu : in std_logic_vector(2 downto 0);
            clk : in std_logic;
            rst : in std_logic;
            S : out signed(7 downto 0);
            flag_zero : out std_logic; 
            flag_negative : out std_logic
        );
    END COMPONENT;

    
    SIGNAL A : signed(7 downto 0) ;
    SIGNAL B : signed(7 downto 0) ;
    SIGNAL Commande_alu : std_logic_vector(2 downto 0) ;
    SIGNAL clk : std_logic ;
    SIGNAL rst : std_logic ;
    SIGNAL S : signed(7 downto 0);
    SIGNAL flag_zero : std_logic; 
    SIGNAL flag_negative : std_logic;
BEGIN

    
    alu_inst : alu
        PORT MAP (
            A => A,
            B => B,
            Commande_alu => Commande_alu,
            clk => clk,
            rst => rst,
            S => S, 
            flag_zero => flag_zero, 
            flag_negative => flag_negative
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
        wait for 20 ns;
        rst <= '0';

        -- Test 1 : 1 + 1 = 2
        A <= to_signed(1, 8);
        B <= to_signed(1, 8);
        Commande_alu <= "001";
        wait for 20 ns;

        -- Test 2 : 5 + 3 = 8
        A <= to_signed(5, 8);
        B <= to_signed(3, 8);
        Commande_alu <= "001";
        wait for 20 ns;

        -- Test 3 : -2 + 4 = 2
        A <= to_signed(-2, 8);
        B <= to_signed(4, 8);
        Commande_alu <= "001";
        wait for 20 ns;

        
        wait;
    end process;

END tb;
