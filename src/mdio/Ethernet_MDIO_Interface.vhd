----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/06/2015 03:28:47 PM
-- Design Name: 
-- Module Name: Ethernet_MDIO_Interface - Behavioral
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
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

USE ieee.std_logic_unsigned.ALL;

entity Ethernet_MDIO_Interface is
   port (
       clk_2MHz: in STD_LOGIC;
       --enable : in std_logic;
       MDIO: inout std_logic;
       --MDIO_out: OUT STD_LOGIC_VECTOR(15 downto 0);
       Eth_status: out std_logic;
       conversion_running : out std_logic;
       error_code: out std_logic_vector(2 downto 0)
   );
end entity Ethernet_MDIO_Interface;

architecture Behavioral of Ethernet_MDIO_Interface is
component mdio_interface is
   generic (
   	mdio_address    : std_logic_vector(4 downto 0);
   	device_address  : std_logic_vector(4 downto 0)
   );
   port (
        reset		: in std_logic;
       

	clk_in 		: in std_logic; -- deve essere < 2.5 MHz!

	--serial_clock_out    : out std_logic := '0'; -- deve essere < 2.5 MHz!
	serial_data     : inout std_logic;

	-- 00: Address
        -- 10: Read-Inc
	-- 11: Read
        -- 01: Write
	opcode  	: in std_logic_vector(1 downto 0);

	data_read       : out std_logic_vector(15 downto 0);
	data_write      : in std_logic_vector(15 downto 0);
	--start_conversion : in std_logic;

	running_conversion  : out std_logic;
	error_code          : out std_logic_vector(2 downto 0);
	hexint 		    : buffer std_logic_vector(3 downto 0)
   );
end component;

signal MDIO_read_out: std_logic_vector(15 downto 0);
signal hexint: std_logic_vector(3 downto 0);

begin

MDIO_master: mdio_interface
generic map(
    mdio_address => "00001",
    device_address => "00011"
    )
port map(
    reset		=> '0',
        
	clk_in 		=> clk_2MHz,

	--serial_clock_out   => MDC,
	serial_data     => MDIO,

	-- 00: Address
        -- 10: Read-Inc
	-- 11: Read
        -- 01: Write
	opcode  	=> "10",

	data_read       =>MDIO_read_out, 
	data_write      =>"0000000000000000",
	--start_conversion => enable,

	running_conversion  => conversion_running,
	error_code          => error_code,
	hexint 		    =>hexint
	);
	
	
	Eth_status <= MDIO_read_out(2);
	
end Behavioral;


--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;

---- Uncomment the following library declaration if using
---- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;
--use IEEE.std_logic_unsigned.all;
----use IEEE.std_logic_arith.all;
---- Uncomment the following library declaration if instantiating
---- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

--entity Ethernet_MDIO_Interface is
--port(
--    clk_4MHz: in STD_LOGIC;
--    OE: OUT STD_LOGIC;
--    MDIO_read_out: OUT STD_LOGIC_VECTOR(15 downto 0);
--    MDIO_LEDs: OUT STD_LOGIC_VECTOR(3 downto 0);
--    counter:OUT STD_LOGIC_VECTOR(6 downto 0);
--    MDIO: inout std_logic;
--    MDIO_tx_out: out std_logic
--    );
--end Ethernet_MDIO_Interface;

--architecture Behavioral of Ethernet_MDIO_Interface is

--constant c_MDIO : std_logic_vector(47 downto 0):= "1111111111111111111111111111111101100001100001Z0"; --idle bit at the end
--signal MDIO_64bit: std_logic_vector(47 downto 0):= "1111111111111111111111111111111101100001100001Z0";
--signal MDIO_16bit_read_out: std_logic_vector(15 downto 0):="0000000000000000";
--signal count_cycle: std_logic_vector(6 downto 0):= "0000000";
--signal read_write: std_logic:='1';
--signal MDIO_tx: std_logic:='0';
--signal MDIO_rx: std_logic:='0';
--signal index: std_logic_vector(6 downto 0);
--TYPE mdio_states IS (START, MDIO_INPUT, MDIO_OUTPUT);

--begin

--MDIO_64bit <= "1111111111111111111111111111111101100001100001Z0";
--MDIO_read_out <= MDIO_16bit_read_out;
--MDIO_LEDs <= MDIO_16bit_read_out(3 downto 0);
--counter<=count_cycle;
--OE <= read_write;

--MDIO_tx_out <=MDIO_tx;
--MDIO <= MDIO_tx when read_write = '1' else 'Z';
--MDIO_rx <= MDIO;


--process(clk_4MHz) begin
--    if(rising_edge(clk_4MHz)) then
--        count_cycle <= count_cycle +1;
--        if(count_cycle = 64) then
--                count_cycle <= (others => '0');
--        end if;
--    end if;
--end process;

--process(clk_4MHz) begin
--    if(rising_edge(clk_4MHz)) then
--        if(count_cycle<48) then
--            read_write <= '1';
--            MDIO_tx <= MDIO_64bit(47-conv_integer(count_cycle));
--        elsif(count_cycle =48) then
--            read_write <='0';
--        elsif(count_cycle=64) then
--            MDIO_tx <= 'Z';
--        else
--            read_write <= '0';
--            MDIO_16bit_read_out(conv_integer(count_cycle) - 49) <=MDIO_rx;
--        end if;
--     end if;
--end process;


--end Behavioral;
