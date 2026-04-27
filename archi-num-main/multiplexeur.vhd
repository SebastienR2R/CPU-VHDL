library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MUX is
    port (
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
end MUX;

architecture dataflow of MUX is
begin

    acces_MUX : process(clk, rst)
    begin
        if rst = '1' then
            A       <= (others => '0');
            B       <= (others => '0');
            data_in <= (others => '0');

        elsif rising_edge(clk) then

            case com_mux(5 downto 4) is
                when "00" => A <= signed(imm);
                when "01" => A <= signed(data_out1);
                when "10" => A <= signed(data_out2);
                when "11" => A <= signed(S);
                when others => A <= (others => '0');
            end case;

            case com_mux(3 downto 2) is
                when "00" => B <= signed(imm);
                when "01" => B <= signed(data_out1);
                when "10" => B <= signed(data_out2);
                when "11" => B <= signed(S);
                when others => B <= (others => '0');
            end case;

            case com_mux(1 downto 0) is
                when "00" => data_in <= imm;
                when "01" => data_in <= data_out1;
                when "10" => data_in <= data_out2;
                when "11" => data_in <= S;
                when others => data_in <= (others => '0');
            end case;

        end if;
    end process;

end dataflow;
