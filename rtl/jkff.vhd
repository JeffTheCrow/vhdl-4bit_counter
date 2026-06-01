library ieee;
use ieee.std_logic_1164.ALL;

entity jkff is
    port (
        J : in std_logic;
        K : in std_logic;
        CLK : in std_logic;
        RST : in std_logic;
        Q : out std_logic;
        Q_bar : out std_logic
    );
end entity;

architecture rtl of jkff is

signal q_state : std_logic := '0';
signal L : std_logic_vector(1 downto 0);

begin

    L <= J & K;
    process(CLK, RST)
    begin
        if (RST = '1') then
            q_state <= '0';
        elsif (rising_edge(clk)) then
            case L is 
                when "00" =>
                    q_state <= q_state;
                when "01" =>
                    q_state <= '0';
                when "10" =>
                    q_state <= '1';
                when "11" =>
                    q_state <= not q_state;
                when others =>
                    null;
            end case;
        end if;
    end process;

Q <= q_state;
Q_bar <= not q_state;
end architecture;
