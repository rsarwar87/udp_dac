----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/08/2022 11:36:43 AM
-- Design Name: 
-- Module Name: pulse_train - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY pulse_train IS
    GENERIC (
        CYCLES   : POSITIVE  := 10;
        INVERTED : STD_LOGIC := '0');
    PORT (
        clk         : IN STD_LOGIC;
        en          : IN STD_LOGIC;
        trigger_in  : IN STD_LOGIC;
        trigger_out : OUT STD_LOGIC);
END pulse_train;

ARCHITECTURE Behavioral OF pulse_train IS
    SIGNAL trigger_buffer : STD_LOGIC := '0';

    TYPE state IS (IDLE, ACTIVE);
    SIGNAL statem  : state    := IDLE;
    SIGNAL counter : POSITIVE := 1;
    SIGNAL boo     : BOOLEAN  := false;

BEGIN
    PROCESS (clk)
    BEGIN
        IF rising_edge(clk) THEN
            trigger_buffer <= trigger_in;
            trigger_out    <= INVERTED;
            boo            <= counter = CYCLES - 1;
            IF en = '1' THEN
                CASE statem IS
                    WHEN IDLE =>
                        counter <= 1;
                        IF trigger_buffer = '0' AND trigger_in = '1' THEN
                            statem <= ACTIVE;
                        END IF;
                    WHEN OTHERS =>
                        counter     <= counter + 1;
                        trigger_out <= NOT INVERTED;
                        IF boo = true THEN
                            statem <= IDLE;
                        END IF;
                END CASE;
            END IF;
        END IF;
    END PROCESS;
END Behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY pulse_trains IS
    GENERIC (
        TOTAL    : POSITIVE  := 10;
        CYCLES   : POSITIVE  := 10;
        INVERTED : STD_LOGIC := '0');
    PORT (
        clk         : IN STD_LOGIC;
        en          : IN STD_LOGIC_VECTOR(TOTAL - 1 DOWNTO 0);
        trigger_in  : IN STD_LOGIC_VECTOR(TOTAL - 1 DOWNTO 0);
        trigger_out : OUT STD_LOGIC_VECTOR(TOTAL - 1 DOWNTO 0));
END pulse_trains;

ARCHITECTURE Behavioral OF pulse_trains IS

    COMPONENT pulse_train IS
        GENERIC (
            CYCLES   : POSITIVE  := 10;
            INVERTED : STD_LOGIC := '0');
        PORT (
            clk         : IN STD_LOGIC;
            en          : IN STD_LOGIC;
            trigger_in  : IN STD_LOGIC;
            trigger_out : OUT STD_LOGIC);
    END COMPONENT;
BEGIN
    trigs : FOR i IN 0 TO TOTAL - 1 GENERATE
        trig : pulse_train
        GENERIC MAP(CYCLES => CYCLES, INVERTED => INVERTED)
        PORT MAP(
            clk         => clk,
            en          => en(i),
            trigger_in  => trigger_in(i),
            trigger_out => trigger_out(i)
        );
    END GENERATE;
END Behavioral;
