library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity four_bit_counter_tb is
end entity;

architecture stim of four_bit_counter_tb is

signal CLK, RST : std_logic := '0';
signal Qa, Qb, Qc, Qd : std_logic;
signal out_vector : std_logic_vector (3 downto 0);
signal CLK_PERIOD : time := 10 ns;

component four_bit_counter is
    port(
        CLK : in std_logic;
        RST : in std_logic;
        Qa : out std_logic;
        Qb : out std_logic;
        Qc : out std_logic;
        Qd : out std_logic 
    );
    end component;

begin

    DUT : four_bit_counter
        port map (
            CLK => CLK,
            RST => RST,
            Qa => Qa,
            Qb => Qb,
            Qc => Qc,
            Qd => Qd
        );

    out_vector <= Qd & Qc & Qb & Qa;

    CLK <= not CLK after CLK_PERIOD / 2;

    stim : process
            variable expected : integer;
    begin
        RST <= '1';
        wait until rising_edge(CLK);
        wait for 1 ns;
        assert out_vector = "0000"
            report "FAIL : Counter Didin't Reset. Got stuck on " &
                    integer'image(to_integer(unsigned(out_vector)))
            severity error;

        RST <= '0';

        for i in 1 to 16 loop
            wait until rising_edge(CLK);
            wait for 1 ns;

            expected := i mod 16;
            assert to_integer(unsigned(out_vector)) = expected
                report "FAIL at step" & integer'image(i) &
                        ": expected " & integer'image(expected) &
                        ", got " & integer'image(to_integer(unsigned(out_vector)))
                    severity error;
        end loop;

        wait until rising_edge(CLK);
        wait until rising_edge(CLK);

        RST <= '1';
        wait until rising_edge(CLK);
        wait for 1 ns;
        assert out_vector = "0000"
            report "FAIL: Mid-count reset did not clear the coutner."
            severity error;

        RST <= '0';
        wait until rising_edge(CLK);
        wait for 1 ns;
        assert to_integer(unsigned(out_vector)) = 1
            report "FAIL: Counter didin't resume from 0 after reset"
            severity error;

        report "All tests PASSED."
        severity note;
        wait;
    end process;

end architecture;
