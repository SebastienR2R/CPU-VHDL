LIBRARY ieee;
USE ieee.std_logic_1164.all; 
use ieee.numeric_std.all;

LIBRARY work;

ENTITY CPU IS 
    PORT
    (
        MAX10_CLK1_50 :  IN  STD_LOGIC;
        SW :  IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        HEX0 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX1 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX2 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX3 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX4 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX5 :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
        LEDR :  OUT  STD_LOGIC_VECTOR(9 DOWNTO 0)
    );
END CPU;

ARCHITECTURE bdf_type OF CPU IS 

COMPONENT seg7_lut
    PORT(iDIG : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
         oSEG : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END COMPONENT;

COMPONENT dig2dec
    PORT(vol : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
         seg0 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
         seg1 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
         seg2 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
         seg3 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
         seg4 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END COMPONENT;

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
        fetch_en : in std_logic;
        clk      : in std_logic;
        rst      : in std_logic;
        PC_load  : in std_logic;
        PC_Jump  : in std_logic_vector(7 downto 0);
        PC_out   : out std_logic_vector(7 downto 0)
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
        PC_jump      : out std_logic_vector(7 downto 0);
        PC_load      : out std_logic;
        clk          : in  std_logic;
        rst          : in  std_logic;
        com_mux      : out std_logic_vector(5 downto 0);
        flag_zero    : in std_logic; 
        flag_negative : in std_logic 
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

SIGNAL zero :  STD_LOGIC;
SIGNAL one :  STD_LOGIC;
SIGNAL HEX_out0 :  STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL HEX_out1 :  STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL HEX_out2 :  STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL HEX_out3 :  STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL HEX_out4 :  STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL seg7_in0 :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL seg7_in1 :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL seg7_in2 :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL seg7_in3 :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL seg7_in4 :  STD_LOGIC_VECTOR(3 DOWNTO 0);

-- SIGNAUX AJOUTES
SIGNAL clk         : std_logic;
SIGNAL rst         : std_logic;
SIGNAL PC_out      : std_logic_vector(7 downto 0);
SIGNAL PC_load     : std_logic;
SIGNAL PC_Jump     : std_logic_vector(7 downto 0);
SIGNAL instruction : std_logic_vector(15 downto 0); 
SIGNAL fetch_en : std_logic; 
SIGNAL A, B, S : signed(7 downto 0);
SIGNAL commande_alu : std_logic_vector(2 downto 0);
SIGNAL imm : std_logic_vector(7 downto 0);
SIGNAL adr1, adr2, adr3 : std_logic_vector(2 downto 0);
SIGNAL rw1, rw2, rw3 : std_logic;
SIGNAL data_out1, data_out2, data_in : std_logic_vector(7 downto 0);
SIGNAL com_mux : std_logic_vector(5 downto 0);
SIGNAL flag_zero : std_logic;
SIGNAL flag_negative : std_logic; 


signal S_16   : std_logic_vector(15 downto 0);
signal S_sign : std_logic;
signal S_abs  : unsigned(7 downto 0);

BEGIN 


b2v_inst : seg7_lut
PORT MAP(iDIG => seg7_in0,
         oSEG => HEX_out4(6 DOWNTO 0));

b2v_inst1 : seg7_lut
PORT MAP(iDIG => seg7_in1,
         oSEG => HEX_out3(6 DOWNTO 0));

b2v_inst2 : seg7_lut
PORT MAP(iDIG => seg7_in2,
         oSEG => HEX_out2(6 DOWNTO 0));

b2v_inst3 : seg7_lut
PORT MAP(iDIG => seg7_in3,
         oSEG => HEX_out1(6 DOWNTO 0));

b2v_inst4 : seg7_lut
PORT MAP(iDIG => seg7_in4,
         oSEG => HEX_out0(6 DOWNTO 0));


b2v_inst5 : dig2dec
PORT MAP(
    vol  => S_16,
    seg0 => seg7_in4,
    seg1 => seg7_in3,
    seg2 => seg7_in2,
    seg3 => seg7_in1,
    seg4 => seg7_in0
);


alu_inst : alu
    PORT MAP(A => A, 
            B => B, 
            commande_alu => commande_alu,
            clk => clk, 
            rst => rst, 
            S => S,
            flag_zero => flag_zero, 
            flag_negative => flag_negative
            );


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


HEX0 <= HEX_out0;
HEX1 <= HEX_out1;
HEX2 <= HEX_out2;
HEX3 <= HEX_out3;
HEX4 <= HEX_out4;

clk <= MAX10_CLK1_50;
rst <= SW(0);


S_sign <= '1' when S < 0 else '0';
S_abs  <= unsigned(abs(S));
S_16   <= std_logic_vector(resize(S_abs, 16));


LEDR <= SW;

END bdf_type;
