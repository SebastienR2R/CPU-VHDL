library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg is
    port(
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
end reg;

architecture reg_a of reg is

    type reg_array is array(0 to 7) of std_logic_vector(7 downto 0);
    signal data_reg : reg_array;

begin
    acces_reg : process(clk, rst)
    begin
        if rst = '1' then
            for k in 0 to 7 loop
                data_reg(k) <= (others => '0');
                
            end loop;
		    data_out1 <= (others => '0');
            data_out2 <= (others => '0');

        elsif rising_edge(clk) then
            

            if rw1 = '1' then
                data_out1 <= data_reg(to_integer(unsigned(adr1)));
            else
                data_reg(to_integer(unsigned(adr1))) <= data_in;
            end if;

            if rw2 = '1' then
                data_out2 <= data_reg(to_integer(unsigned(adr2)));
            else
                data_reg(to_integer(unsigned(adr2))) <= data_in;
            end if;

            if rw3 = '0' then
                data_reg(to_integer(unsigned(adr3))) <= data_in;
                    
            end if;

                

        end if;
    end process;
end reg_a;
