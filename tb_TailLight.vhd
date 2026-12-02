library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_TailLight is
end tb_TailLight;

architecture behavior of tb_TailLight is

    component TailLight
    Generic ( MAX_COUNT : integer );
    Port ( clk, reset, left, right, haz : in STD_LOGIC;
           la, lb, lc, ra, rb, rc : out STD_LOGIC);
    end component;

    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';
    signal left  : std_logic := '0';
    signal right : std_logic := '0';
    signal haz   : std_logic := '0';
    signal la, lb, lc, ra, rb, rc : std_logic;

    constant clk_period : time := 10 ns;

begin
    uut: TailLight 
    GENERIC MAP ( MAX_COUNT => 5 )
    PORT MAP (
        clk => clk, reset => reset,
        left => left, right => right, haz => haz,
        la => la, lb => lb, lc => lc,
        ra => ra, rb => rb, rc => rc
    );

    clk_process :process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        -- Initial Reset
        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        wait for 100 ns;

        -- Test Left Turn
        left <= '1';
        wait for 800 ns; 
        left <= '0';
        wait for 200 ns;

        -- Test Right Turn
        right <= '1';
        wait for 800 ns;
        right <= '0';
        wait for 200 ns;

        -- Test Hazard lights
        haz <= '1';
        wait for 800 ns;
        haz <= '0';
        wait for 200 ns;
        
        -- Test Error State (Both Left and Right ON simultaneously)
        left <= '1';
        right <= '1';
        wait for 800 ns;
        left <= '0';
        right <= '0';
        wait for 200 ns;

        wait; -- Stop simulation
    end process;
end behavior;
