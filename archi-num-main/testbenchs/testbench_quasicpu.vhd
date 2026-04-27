LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_quasicpu IS
END testbench_quasicpu;

ARCHITECTURE tb OF testbench_quasicpu IS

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

    COMPONENT alu
        PORT(
            A : in signed(7 downto 0);
            B : in signed(7 downto 0);
            commande_alu : in std_logic_vector(2 downto 0);
            clk : in std_logic;
            rst : in std_logic;
            S : out signed(7 downto 0);
            flag_negative : out std_logic; 
            flag_zero : out std_logic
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

    SIGNAL clk         : std_logic;
    SIGNAL rst         : std_logic;
    SIGNAL PC_out      : std_logic_vector(7 downto 0);
    SIGNAL PC_load     : std_logic;
    SIGNAL PC_Jump     : std_logic_vector(7 downto 0);
    SIGNAL instruction : std_logic_vector(15 downto 0); 
    SIGNAL fetch_en : std_logic; 
    SIGNAL A, B, S : signed(7 downto 0) ;
    SIGNAL commande_alu : std_logic_vector(2 downto 0) ;
    SIGNAL imm : std_logic_vector(7 downto 0) ;
    SIGNAL adr1, adr2, adr3 : std_logic_vector(2 downto 0);
    SIGNAL rw1, rw2, rw3 : std_logic;
    SIGNAL data_out1, data_out2, data_in : std_logic_vector(7 downto 0);
    SIGNAL com_mux : std_logic_vector(5 downto 0);
    SIGNAL flag_zero : std_logic; 
    SIGNAL flag_negative : std_logic; 
    

BEGIN

    alu_inst : alu
        PORT MAP(A => A, B => B, commande_alu => commande_alu,
                 clk => clk, rst => rst, S => S, 
                 flag_negative=> flag_negative, flag_zero => flag_zero);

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
            flag_negative => flag_negative, 
            flag_zero => flag_zero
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
        wait for 20 ns;
        rst <= '0';

        
        wait;
    end process;

END tb;

