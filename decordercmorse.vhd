library ieee;
use ieee.std_logic_1164.all;

entity decordercmorse is
    port (
        CLOCK_50 : in  std_logic;                     
        KEY      : in  std_logic_vector(1 downto 0);  
        SW       : in  std_logic_vector(2 downto 0);  
        LEDR     : out std_logic_vector(0 downto 0)   
    );
end entity decordercmorse;

architecture arq_top of decordercmorse is

    signal clk_medio_sig   : std_logic;
    signal patron_sig      : std_logic_vector(3 downto 0);
    signal longitud_sig    : std_logic_vector(2 downto 0);
    signal carga_sig       : std_logic;
    signal habilita_sig    : std_logic;
    signal bit_actual_sig  : std_logic;
    signal fin_conteo_sig  : std_logic;

    component divisordefrecuencia05 is
        port (
            clk     : in  std_logic;
            reset   : in  std_logic;
            clk_out : out std_logic
        );
    end component;

    component logicadeselecciondeletras is
        port (
            sw            : in  std_logic_vector(2 downto 0);
            morse_pattern : out std_logic_vector(3 downto 0);
            length        : out std_logic_vector(2 downto 0)
        );
    end component;

    component registrodecorrimiento is
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            load      : in  std_logic;
            enable    : in  std_logic;
            data_in   : in  std_logic_vector(3 downto 0);
            shift_out : out std_logic
        );
    end component;

    component contadordelongitud is
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            load      : in  std_logic;
            enable    : in  std_logic;
            length_in : in  std_logic_vector(2 downto 0);
            is_zero   : out std_logic
        );
    end component;

    component fsmcmorse is
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            start_btn : in  std_logic;
            clk_half  : in  std_logic;
            is_zero   : in  std_logic;
            shift_out : in  std_logic;
            load      : out std_logic;
            enable    : out std_logic;
            led_out   : out std_logic
        );
    end component;

begin

    U_DIV: divisordefrecuencia05
        port map (
            clk     => CLOCK_50,
            reset   => KEY(0),
            clk_out => clk_medio_sig
        );

    U_SEL: logicadeselecciondeletras
        port map (
            sw            => SW,
            morse_pattern => patron_sig,
            length        => longitud_sig
        );

    U_SHIFT: registrodecorrimiento
        port map (
            clk       => CLOCK_50,
            reset     => KEY(0),
            load      => carga_sig,
            enable    => habilita_sig,
            data_in   => patron_sig,
            shift_out => bit_actual_sig
        );

    U_COUNT: contadordelongitud
        port map (
            clk       => CLOCK_50,
            reset     => KEY(0),
            load      => carga_sig,
            enable    => habilita_sig,
            length_in => longitud_sig,
            is_zero   => fin_conteo_sig
        );

    U_FSM: fsmcmorse
        port map (
            clk       => CLOCK_50,
            reset     => KEY(0),
            start_btn => KEY(1),
            clk_half  => clk_medio_sig,
            is_zero   => fin_conteo_sig,
            shift_out => bit_actual_sig,
            load      => carga_sig,
            enable    => habilita_sig,
            led_out   => LEDR(0)
        );

end architecture arq_top;