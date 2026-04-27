LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_reg IS
END testbench_reg;

ARCHITECTURE tb OF testbench_reg IS

    COMPONENT reg
        PORT(
            clk       : in std_logic;
            rst       : in std_logic;
            adr1      : in std_logic_vector(2 downto 0);
            adr2      : in std_logic_vector(2 downto 0);
            adr3      : in std_logic_vector(2 downto 0);
            Data_in   : in std_logic_vector(7 downto 0);
            Data_out1 : out std_logic_vector(7 downto 0);
            Data_out2 : out std_logic_vector(7 downto 0);
            rw1       : in std_logic;
            rw2       : in std_logic;
            rw3       : in std_logic
        );
    END COMPONENT;

    SIGNAL clk       : std_logic ;
    SIGNAL rst       : std_logic ;
    SIGNAL adr1      : std_logic_vector(2 downto 0) ;
    SIGNAL adr2      : std_logic_vector(2 downto 0) ;
    SIGNAL adr3      : std_logic_vector(2 downto 0) ;
    SIGNAL Data_in   : std_logic_vector(7 downto 0) ;
    SIGNAL Data_out1 : std_logic_vector(7 downto 0);
    SIGNAL Data_out2 : std_logic_vector(7 downto 0);
    SIGNAL rw1       : std_logic ;
    SIGNAL rw2       : std_logic ;
    SIGNAL rw3       : std_logic ;

BEGIN

    reg_inst : reg
        PORT MAP (
            clk       => clk,
            rst       => rst,
            adr1      => adr1,
            adr2      => adr2,
            adr3      => adr3,
            Data_in   => Data_in,
            Data_out1 => Data_out1,
            Data_out2 => Data_out2,
            rw1       => rw1,
            rw2       => rw2,
            rw3       => rw3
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
        Data_in <= "00000010";
        rw1 <= '0';
        adr1 <= "000";
        wait for 20 ns;

        rw1 <= '1';
        adr1 <= "000";
        wait for 20 ns;

        wait;
    end process;

END tb;


