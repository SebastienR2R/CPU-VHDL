LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY testbench_mux IS
END testbench_mux;

ARCHITECTURE tb OF testbench_mux IS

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

    SIGNAL imm        : std_logic_vector(7 downto 0);
    SIGNAL data_out1  : std_logic_vector(7 downto 0);
    SIGNAL data_out2  : std_logic_vector(7 downto 0);
    SIGNAL S          : std_logic_vector(7 downto 0);
    SIGNAL clk        : std_logic;
    SIGNAL rst        : std_logic;
    SIGNAL A          : signed(7 downto 0);
    SIGNAL B          : signed(7 downto 0);
    SIGNAL data_in    : std_logic_vector(7 downto 0);
    SIGNAL com_mux    : std_logic_vector(5 downto 0);

BEGIN

    mux_inst : mux
        PORT MAP (
            imm       => imm,
            data_out1 => data_out1,
            data_out2 => data_out2,
            S         => S,
            clk       => clk,
            rst       => rst,
            A         => A,
            B         => B,
            data_in   => data_in,
            com_mux   => com_mux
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

        imm        <= "00000001";
        data_out1 <= "00000010";
        data_out2 <= "00000011";
        S          <= "00000100";
        com_mux    <= "011011";

        wait for 20 ns;
        wait;
    end process;

END tb;

