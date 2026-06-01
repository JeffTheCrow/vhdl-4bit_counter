library ieee;
use ieee.std_logic_1164.all;

entity four_bit_counter is
    port (
        CLK : in std_logic;
        RST : in std_logic;
        Qa : out std_logic;
        Qb : out std_logic;
        Qc : out std_logic;
        Qd : out std_logic 
    );
end entity;
-- Qa is LSB, Qd MSB

architecture rtl of four_bit_counter is

signal Qa_s, Qb_s, Qc_s, Qd_s : std_logic;
signal Qa_n, Qb_n, Qc_n, Qd_n : std_logic;
signal M, L : std_logic;

component jkff is
    port (
        J : in std_logic;
        K : in std_logic;
        CLK : in std_logic;
        RST : in std_logic;
        Q : out std_logic;
        Q_bar : out std_logic
    );
end component;

begin

JKFF0 : jkff
 port map(
    J => '1',
    K => '1',
    CLK => CLK,
    RST => RST,
    Q => Qa_s,
    Q_bar => Qa_n
);

JKFF1 : jkff
 port map(
    J => Qa_s,
    K => Qa_s,
    CLK => CLK,
    RST => RST,
    Q => Qb_s,
    Q_bar => Qb_n
);

JKFF2 : jkff
 port map(
    J => M,
    K => M,
    CLK => CLK,
    RST => RST,
    Q => Qc_s,
    Q_bar => Qc_n
);

JKFF3 : jkff
 port map(
    J => L,
    K => L,
    CLK => CLK,
    RST => RST,
    Q => Qd_s,
    Q_bar => Qd_n
);

M <= Qa_s AND Qb_s;
L <= Qa_s AND Qb_s AND Qc_s;

Qa <= Qa_s;
Qb <= Qb_s;
Qc <= Qc_s;
Qd <= Qd_s;

end architecture;