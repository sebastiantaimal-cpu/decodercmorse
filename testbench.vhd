library ieee;
use ieee.std_logic_1164.all;

entity testbench is
end entity testbench;

architecture arq_tb_fsm of testbench is

    
    component fsmcmorse is
        port (
            clk         : in  std_logic; 
            reset       : in  std_logic; 
            start_btn   : in  std_logic; 
            clk_half    : in  std_logic; 
            is_zero     : in  std_logic; 
            shift_out   : in  std_logic; 
            load        : out std_logic; 
            enable      : out std_logic; 
            led_out     : out std_logic  
        );
    end component;

    
    signal clk_tb       : std_logic := '0';
    signal reset_tb     : std_logic := '1';
    signal start_btn_tb : std_logic := '1';
    signal clk_half_tb  : std_logic := '0';
    signal is_zero_tb   : std_logic := '0';
    signal shift_out_tb : std_logic := '0';
    
    
    signal load_tb      : std_logic;
    signal enable_tb    : std_logic;
    signal led_out_tb   : std_logic;

begin

    
    UUT: fsmcmorse
        port map (
            clk         => clk_tb,
            reset       => reset_tb,
            start_btn   => start_btn_tb,
            clk_half    => clk_half_tb,
            is_zero     => is_zero_tb,
            shift_out   => shift_out_tb,
            load        => load_tb,
            enable      => enable_tb,
            led_out     => led_out_tb
        );

    
    clk_tb <= not clk_tb after 5 ns;

    
    clk_half_tb <= not clk_half_tb after 10 ns;

    process
    begin
        
        reset_tb <= '0';
        start_btn_tb <= '1';
        is_zero_tb <= '0';
        shift_out_tb <= '0';
        wait for 10 ns;

        reset_tb <= '1';
        wait for 10 ns;

        start_btn_tb <= '0';
        wait for 10 ns;
        start_btn_tb <= '1';

        
        wait for 20 ns;
        
        wait;
    end process;

end architecture arq_tb_fsm;
