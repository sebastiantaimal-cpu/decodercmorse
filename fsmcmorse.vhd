library ieee;
use ieee.std_logic_1164.all;

entity fsmcmorse is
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
end entity fsmcmorse;

architecture arq_fsm of fsmcmorse is

    type tipo_estado is (ESPERAR_INICIO, EVALUAR_BIT, EMITIR_PUNTO, EMITIR_RAYA, PAUSA_ENTRE_SIMBOLOS);
    signal estado_actual, estado_siguiente : tipo_estado;

    signal clk_medio_previo : std_logic := '0';
    signal pulso_medio      : std_logic;

begin

    -- Detector de flancos para la base de tiempo
    process (clk, reset)
    begin
        if (reset = '0') then
            clk_medio_previo <= '0';
        elsif rising_edge(clk) then
            clk_medio_previo <= clk_half;
        end if;
    end process;
    
    pulso_medio <= '1' when (clk_half /= clk_medio_previo) else '0';


    ------------------------------------------------------------------
    -- 1. MEMORIA DE ESTADO (State Register - Síncrono)
    ------------------------------------------------------------------
    process (clk, reset)
    begin
        if (reset = '0') then
            estado_actual <= ESPERAR_INICIO;
        elsif rising_edge(clk) then
            estado_actual <= estado_siguiente;
        end if;
    end process;


    ------------------------------------------------------------------
    -- 2. LÓGICA DE PRÓXIMO ESTADO (Combinacional)
    ------------------------------------------------------------------
    process (estado_actual, start_btn, is_zero, shift_out, pulso_medio)
    begin
        estado_siguiente <= estado_actual;

        case estado_actual is
            when ESPERAR_INICIO =>
                if (start_btn = '0') then 
                    estado_siguiente <= EVALUAR_BIT;
                end if;

            when EVALUAR_BIT =>
                if (is_zero = '1') then
                    estado_siguiente <= ESPERAR_INICIO;
                else
                    if (shift_out = '0') then
                        estado_siguiente <= EMITIR_PUNTO;  
                    else
                        estado_siguiente <= EMITIR_RAYA; 
                    end if;
                end if;

            when EMITIR_PUNTO =>
                if (pulso_medio = '1') then 
                    estado_siguiente <= PAUSA_ENTRE_SIMBOLOS;
                end if;

            when EMITIR_RAYA =>
                if (pulso_medio = '1') then 
                    estado_siguiente <= PAUSA_ENTRE_SIMBOLOS;
                end if;

            when PAUSA_ENTRE_SIMBOLOS =>
                estado_siguiente <= EVALUAR_BIT;

            when others =>
                estado_siguiente <= ESPERAR_INICIO;
        end case;
    end process;


    ------------------------------------------------------------------
    -- 3. LÓGICA DE SALIDA (Output Logic - Combinacional)
    ------------------------------------------------------------------
    process (estado_actual)
    begin
        load    <= '0';
        enable  <= '0';
        led_out <= '0';

        case estado_actual is
            when ESPERAR_INICIO =>
                load    <= '0';
                enable  <= '0';
                led_out <= '0';

            when EVALUAR_BIT =>
                load    <= '1'; 
                enable  <= '0';
                led_out <= '0';

            when EMITIR_PUNTO =>
                led_out <= '1'; 

            when EMITIR_RAYA =>
                led_out <= '1'; 

            when PAUSA_ENTRE_SIMBOLOS =>
                led_out <= '0';
                enable  <= '1'; 

            when others =>
                load    <= '0';
                enable  <= '0';
                led_out <= '0';
        end case;
    end process;

end architecture arq_fsm;