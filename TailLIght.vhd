library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TailLight is
    Generic ( MAX_COUNT : integer := 24999999 ); 
    Port ( clk   : in STD_LOGIC;
           reset : in STD_LOGIC; 
           left  : in STD_LOGIC; 
           right : in STD_LOGIC; 
           haz   : in STD_LOGIC; 
           la, lb, lc : out STD_LOGIC; 
           ra, rb, rc : out STD_LOGIC  
         );
end TailLight;

architecture Behavioral of TailLight is
    type state_type is (ALL_OFF, IDLE, L1, L2, L3, R1, R2, R3, H_ON, ERR_STATE);
    signal state, next_state : state_type;

    signal clk_div : std_logic := '0';
    signal counter : integer range 0 to MAX_COUNT := 0;

begin
    -- 1. Clock Divider Process
    process(clk, reset)
    begin
        if reset = '1' then
            counter <= 0;
            clk_div <= '0';
        elsif rising_edge(clk) then
            if counter = MAX_COUNT then
                counter <= 0;
                clk_div <= not clk_div;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    -- 2. State Register Process
    process(clk_div, reset)
    begin
        if reset = '1' then
            state <= ALL_OFF;
        elsif rising_edge(clk_div) then
            state <= next_state;
        end if;
    end process;

    -- 3. Next State and Output Logic
    process(state, left, right, haz)
    begin
        case state is
            when ALL_OFF =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '0'; rb <= '0'; rc <= '0';
                next_state <= IDLE;

            when IDLE =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '0'; rb <= '0'; rc <= '0';
                
                if left = '1' and right = '1' then
                    next_state <= ERR_STATE;
                elsif haz = '1' then
                    next_state <= H_ON;
                elsif left = '1' then
                    next_state <= L1;
                elsif right = '1' then
                    next_state <= R1;
                else
                    next_state <= IDLE;
                end if;

            when L1 =>
                la <= '1'; lb <= '0'; lc <= '0';
                ra <= '0'; rb <= '0'; rc <= '0';
                if left = '1' and right = '1' then next_state <= ERR_STATE;
                elsif haz = '1' then next_state <= H_ON;
                else next_state <= L2; end if;

            when L2 =>
                la <= '1'; lb <= '1'; lc <= '0';
                ra <= '0'; rb <= '0'; rc <= '0';
                if left = '1' and right = '1' then next_state <= ERR_STATE;
                elsif haz = '1' then next_state <= H_ON;
                else next_state <= L3; end if;

            when L3 =>
                la <= '1'; lb <= '1'; lc <= '1';
                ra <= '0'; rb <= '0'; rc <= '0';
                next_state <= ALL_OFF; 

            when R1 =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '1'; rb <= '0'; rc <= '0';
                if left = '1' and right = '1' then next_state <= ERR_STATE;
                elsif haz = '1' then next_state <= H_ON;
                else next_state <= R2; end if;

            when R2 =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '1'; rb <= '1'; rc <= '0';
                if left = '1' and right = '1' then next_state <= ERR_STATE;
                elsif haz = '1' then next_state <= H_ON;
                else next_state <= R3; end if;

            when R3 =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '1'; rb <= '1'; rc <= '1';
                next_state <= ALL_OFF; 

            when H_ON =>
                la <= '1'; lb <= '1'; lc <= '1';
                ra <= '1'; rb <= '1'; rc <= '1';
                if left = '1' and right = '1' then 
                    next_state <= ERR_STATE;
                else 
                    next_state <= ALL_OFF; 
                end if;

            when ERR_STATE =>
                la <= '1'; lb <= '1'; lc <= '1';
                ra <= '1'; rb <= '1'; rc <= '1';
                if left = '1' and right = '1' then
                    next_state <= ERR_STATE;
                else
                    next_state <= ALL_OFF;
                end if;

            when others =>
                la <= '0'; lb <= '0'; lc <= '0';
                ra <= '0'; rb <= '0'; rc <= '0';
                next_state <= ALL_OFF;
        end case;
    end process;
end Behavioral;
