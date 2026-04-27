LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_decodeur IS
END testbench_decodeur;

ARCHITECTURE tb OF testbench_decodeur IS

    COMPONENT decodeur
        PORT(
            instruction  : in  std_logic_vector(15 downto 0);
        imm          : out std_logic_vector(7 downto 0);
        commande_alu : out std_logic_vector(2 downto 0);
        adr1         : out std_logic_vector(2 downto 0);
        adr2         : out std_logic_vector(2 downto 0);
        adr3         : out std_logic_vector(2 downto 0);
        rw1          : out std_logic;
        rw2          : out std_logic;
        rw3          : out std_logic;
        PC_jump      : out std_logic_vector(7 downto 0);
        PC_load      : out std_logic;
        clk          : in  std_logic;
        rst          : in  std_logic;
        com_mux      : out std_logic_vector(5 downto 0);
        flag_zero : in std_logic; 
        flag_negative : in std_logic
        );
    END COMPONENT;

    SIGNAL instruction   : std_logic_vector(15 downto 0);
    SIGNAL imm           : std_logic_vector(7 downto 0);
    SIGNAL commande_alu  : std_logic_vector(2 downto 0);
    SIGNAL adr1          : std_logic_vector(2 downto 0);
    SIGNAL adr2          : std_logic_vector(2 downto 0);
    SIGNAL adr3          : std_logic_vector(2 downto 0);
    SIGNAL rw1           : std_logic; 
    SIGNAL rw2           : std_logic; 
    SIGNAL rw3           : std_logic;
    SIGNAL PC_jump       : std_logic_vector(7 downto 0); 
    SIGNAL PC_load       : std_logic;
    SIGNAL clk           : std_logic;
    SIGNAL rst           : std_logic ; 
    SIGNAL com_mux       : std_logic_vector(5 downto 0);
    SIGNAL flag_zero     : std_logic; 
    SIGNAL flag_negative : std_logic; 


BEGIN

    decodeur_inst : ENTITY work.decodeur
        PORT MAP (
            instruction  => instruction,
            imm          => imm,
            commande_alu => commande_alu,
            adr1         => adr1,
            adr2         => adr2,
            adr3         => adr3,
            rw1          => rw1,
            rw2          => rw2,
            rw3          => rw3,
            PC_jump      => PC_jump,
            PC_load      => PC_load,
            clk          => clk,
            rst          => rst,
            com_mux      => com_mux,
            flag_negative => flag_negative, 
            flag_zero => flag_zero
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

        instruction <= "0100000100000111";
        wait for 20 ns;

        instruction <= "0000101000000100";
        wait;
    end process;

END tb;

