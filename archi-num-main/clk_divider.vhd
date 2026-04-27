library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clk_divider is
    port(
        clk      : in  std_logic;
        rst      : in  std_logic;
        fetch_en : out std_logic
    );
end clk_divider;

architecture rtl of clk_divider is

    signal counter : unsigned(2 downto 0) := (others => '0');

begin

    process(clk, rst)
    begin
        if rst = '1' then
            counter  <= (others => '0');
            fetch_en <= '0';

        elsif rising_edge(clk) then
            fetch_en <= '0';  

            if counter = 6 then
                fetch_en <= '1';
                counter  <= (others => '0');
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

end rtl;
