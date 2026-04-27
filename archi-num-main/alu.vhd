library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU is
    port (
        A : in signed(7 downto 0);
        B : in signed(7 downto 0);
        commande_alu : in std_logic_vector(2 downto 0);
        clk : in std_logic;
        rst : in std_logic;
        S : out signed(7 downto 0);
        flag_zero : out std_logic;
        flag_negative : out std_logic
    );
end ALU;

architecture dataflow of ALU is
    signal result : signed(7 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
            S <= (others => '0');
            flag_zero <= '1';
            flag_negative <= '0';
        elsif rising_edge(clk) then
            case commande_alu is
                when "001" => result <= A + B;
                when "010" => result <= A - B;
                when "011" => result <= A and B;
                when "100" => result <= A xor B;
                when "101" => result <= shift_right(A,1);
                when "110" => result <= shift_left(A,1);
                when "111" => result <= A - B;
                when others => result <= (others => '0');
            end case;

            S <= result;
            if commande_alu = "111" then 
                if result = 0 then
                    flag_zero <= '1';
                else
                    flag_zero <= '0';
                end if;
                flag_negative <= result(7);
            end if;

            
            

        end if;
    end process;
end dataflow;



