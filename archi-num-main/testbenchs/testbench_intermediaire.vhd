LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_intermediaire IS
END testbench_intermediaire;

ARCHITECTURE tb OF testbench_intermediaire IS

    COMPONENT alu
        PORT(
            A : in signed(7 downto 0);
            B : in signed(7 downto 0);
            commande_alu : in std_logic_vector(2 downto 0);
            clk : in std_logic;
            rst : in std_logic;
            S : out signed(7 downto 0); 
            flag_zero : out std_logic; 
            flag_negative : out std_logic 
        );
    END COMPONENT;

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
            en           : out std_logic;
            PC_jump      : out std_logic_vector(7 downto 0);
            PC_load      : out std_logic;
            clk          : in  std_logic;
            rst          : in  std_logic;
            com_mux      : out std_logic_vector(5 downto 0);
            flag_negative : in std_logic; 
            flag_zero : in std_logic
        );
    END COMPONENT;

    COMPONENT mux
        PORT(
            imm       : in  std_logic_vector(7 downto 0);
            data_out1 : in  std_logic_vector(7 downto 0);
            data_out2 : in  std_logic_vector(7 downto 0);
            S         : in  std_logic_vector(7 downto 0);
            clk       : in  std_logic;
            rst       : in  std_logic;
            A         : out signed(7 downto 0);
            B         : out signed(7 downto 0);
            data_in   : out std_logic_vector(7 downto 0);
            com_mux   : in  std_logic_vector(5 downto 0)
        );
    END COMPONENT;

    COMPONENT reg
        PORT(
            en        : in std_logic;
            clk       : in std_logic;
            rst       : in std_logic;
            adr1      : in std_logic_vector(2 downto 0);
            adr2      : in std_logic_vector(2 downto 0);
            adr3      : in std_logic_vector(2 downto 0);
            data_in   : in std_logic_vector(7 downto 0);
            data_out1 : out std_logic_vector(7 downto 0);
            data_out2 : out std_logic_vector(7 downto 0);
            rw1       : in std_logic;
            rw2       : in std_logic;
            rw3       : in std_logic
        );
    END COMPONENT;

    -- Signaux
    SIGNAL A, B, S : signed(7 downto 0) ;
    SIGNAL commande_alu : std_logic_vector(2 downto 0) ;
    SIGNAL clk : std_logic ;
    SIGNAL rst : std_logic ;
    SIGNAL instruction : std_logic_vector(15 downto 0) ;
    SIGNAL imm : std_logic_vector(7 downto 0) ;
    SIGNAL adr1, adr2, adr3 : std_logic_vector(2 downto 0) ;
    SIGNAL rw1, rw2, rw3 : std_logic ;
    SIGNAL PC_jump : std_logic_vector(7 downto 0) ;
    SIGNAL PC_load : std_logic ;
    SIGNAL data_out1, data_out2, data_in : std_logic_vector(7 downto 0) ;
    SIGNAL com_mux : std_logic_vector(5 downto 0) ;
    SIGNAL flag_negative : std_logic;  
    SIGNAL flag_zero : std_logic;

BEGIN

    
    alu_inst : alu
        PORT MAP(A => A, B => B, commande_alu => commande_alu,
                 clk => clk, rst => rst, S => S, flag_zero=> flag_zero, flag_negative=>flag_negative);

    decodeur_inst : decodeur
        PORT MAP(
            instruction => instruction,
            imm => imm,
            commande_alu => commande_alu,
            adr1 => adr1,
            adr2 => adr2,
            adr3 => adr3,
            rw1 => rw1,
            rw2 => rw2,
            rw3 => rw3,
            PC_jump => PC_jump,
            PC_load => PC_load,
            clk => clk,
            rst => rst,
            com_mux => com_mux,
            flag_zero => flag_zero, 
            flag_negative => flag_negative
        );

    mux_inst : mux
        PORT MAP(
            imm => imm,
            data_out1 => data_out1,
            data_out2 => data_out2,
            S => std_logic_vector(S),
            clk => clk,
            rst => rst,
            A => A,
            B => B,
            data_in => data_in,
            com_mux => com_mux
        );

    regfile_inst : reg
        PORT MAP(
            clk => clk,
            rst => rst,
            adr1 => adr1,
            adr2 => adr2,
            adr3 => adr3,
            data_in => data_in,
            data_out1 => data_out1,
            data_out2 => data_out2,
            rw1 => rw1,
            rw2 => rw2,
            rw3 => rw3
        );
    
    

    
    clk_process : process
    begin
        clk <= '0'; wait for 5 ns;
        clk <= '1'; wait for 5 ns;
    end process;

    
    stim_proc : process
    begin
        rst <= '1';
        instruction <= (others => '0');
        wait for 20 ns;

        wait until rising_edge(clk);
        rst <= '0';
        --
        -- MOV R1, #7
        instruction <= "0100000100000111";
        wait for 60 ns;
	
        -- ADD R3, R1, R2
        instruction <= "0000101000000100";
        wait for 60 ns;

        instruction <= "0100001100000011";
        wait for 60 ns;
        
        instruction <= "0000110001101000";
        

        wait;
    end process;

END tb;

