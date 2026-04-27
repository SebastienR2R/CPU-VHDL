library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom is
    port(
        clk         : in std_logic;
        rst         : in std_logic; -- optionnel ici
        PC_out      : in std_logic_vector(7 downto 0);
        instruction : out std_logic_vector(15 downto 0)
    );
end rom;

architecture rom_a of rom is

    type rom_array is array(0 to 255) of std_logic_vector(15 downto 0);

    constant DATA_ROM : rom_array := (
    0 => "0100000001111011",
    1 => "0100000100100001",
    2 => "0011100000111000",
    3 => "0101000000001101",
    4 => "0011100000000100",
    5 => "0101000100001001",
    6 => "0001001000000100",
    7 => "0000100001011000",
    8 => "0100100000000100",
    9 => "0000101000011000",
    10 => "0000100000111000",
    11 => "0000100101011000",
    12 => "0100100000000010",
    13 => "0000101000011000",
    14 => "0000100001011000",
    others => "0000000000000000"
);
begin

    acces_rom : process(clk)
    begin
        if rising_edge(clk) then
            instruction <= DATA_ROM(to_integer(unsigned(PC_out)));
        end if;
    end process acces_rom;

end rom_a;
