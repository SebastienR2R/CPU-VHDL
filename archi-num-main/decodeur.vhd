library ieee;
use ieee.std_logic_1164.all;

entity decodeur is
    port (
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
end decodeur;

architecture dataflow of decodeur is
begin

    acces_decodeur : process(clk, rst)
    begin
        if rst = '1' then
            imm          <= (others => '0');
            commande_alu <= (others => '0');
            adr1         <= (others => '0');
            adr2         <= (others => '0');
            adr3         <= (others => '0');
            rw1          <= '0';
            rw2          <= '0';
            rw3          <= '0';
            PC_jump      <= (others => '0');
            PC_load      <= '0';
            com_mux      <= (others => '0');

        elsif rising_edge(clk) then
            PC_load <= '0';

            case instruction(15 downto 14) is

                when "00" =>
                    rw1 <= '1';
                    rw2 <= '1';
                    adr3 <= instruction(10 downto 8);
                    adr1 <= instruction(7 downto 5);
                    adr2 <= instruction(4 downto 2);
                    com_mux <= "011011";

                    case instruction(13 downto 11) is
                        when "000" =>
                            rw3 <= '0';

                        when "001" =>
                            commande_alu <= "001";
                            rw3 <= '0';

                        when "010" =>
                            commande_alu <= "010";
                            rw3 <= '0';

                        when "011" =>
                            commande_alu <= "011";
                            rw3 <= '0';

                        when "100" =>
                            commande_alu <= "100";
                            rw3 <= '0';

                        when "101" =>
                            commande_alu <= "101";
                            rw3 <= '0';

                        when "110" =>
                            commande_alu <= "110";
                            rw3 <= '0';

                        when "111" => 
                            commande_alu <= "111";
                            rw3 <= '1';



                        when others =>
                            null;
                    end case;

                when "01" =>
                    case instruction(13 downto 11) is
                        when "000" =>
                            adr1 <= instruction(10 downto 8);
                            rw1 <= '0';
                            rw2 <= '1';
                            rw3 <= '1';
                            com_mux <= "000000";
                            imm <= instruction(7 downto 0);

                        when "001" =>
                            PC_load <= '1';
                            PC_jump <= instruction(7 downto 0);
                        
                        when "010" => 
                            case instruction(10 downto 8) is 
                                when "000" => 
                                    if flag_zero='1' then 
                                        PC_load <= '1';
                                        PC_jump <= instruction(7 downto 0);
                                    end if;
                                when "001" => 
                                    if flag_negative='1' then
                                        PC_load <= '1';
                                        PC_jump <= instruction(7 downto 0);
                                    end if;
                                when others => null;
                            end case;

                        when others =>
                            null;
                    end case;

                when "11" =>
                    null;

                when others =>
                    null;
            end case;
        end if;
    end process;

end dataflow;
