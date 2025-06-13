---------------------------------------------------------------------------------------------------
-- Title       : Gigabit Ethernet SURF core wrapper
-- Project     : UKAEA
---------------------------------------------------------------------------------------------------
-- File        : gig_ethernet_gth_uplus.vhd
-- Company     : Cosylab
-- Platform    : Xilinx FPGAs
---------------------------------------------------------------------------------------------------
-- Description: Wraps the SURF gigabit ethernet core wrapper for koheron
--  the clock was updated to avoid constraining core_clk frequency.
--  The GT reference clock must be 156.25MHz and an mmcm is used to derived the clocks for the
--  Ethernet core.
---------------------------------------------------------------------------------------------------
-- Revisions:  Revisions and documentation are controlled by
-- the revision control system (RCS).
---------------------------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


Library UNISIM;
use UNISIM.vcomponents.all;
Library xpm;
use xpm.vcomponents.all;

library surf;
use surf.StdRtlPkg.all;
use surf.AxiStreamPkg.all;
use surf.AxiLitePkg.all;
use surf.SsiPkg.all;
use surf.EthMacPkg.all;
use surf.GigEthPkg.all;
---------------------------------------------------------------------------------------------------
entity gig_ethernet_mac_uplus is
   generic (
      
		-- Parameters of Axi Slave Bus Interface S00_AXI
		C_S00_AXI_DATA_WIDTH	: integer	:= 32;
		C_S00_AXI_ADDR_WIDTH	: integer	:= 7;
   
      SIMULATION_G         : boolean                       := false;
      DEBUG_G              : string                        := "false";
      SYNTH_MODE_G         : string                        := "xpm";
      PHY_TYPE_G        : string                   := "GMII";  -- "GMII", "XGMII", or "XLGMII"
      MEMORY_TYPE_G     : string                   := "ultra";
      AN_ADV_CONFIG_INIT_G : std_logic_vector(15 downto 0) := x"0020"  -- 1000BASE-X Full duplex
      );
   port (
      -- Core clock
      core_clk         : in  std_logic;
      core_nrst         : in  std_logic;
      --
      
      
		ctrl_axi_awaddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		ctrl_axi_awprot	: in std_logic_vector(2 downto 0);
		ctrl_axi_awvalid	: in std_logic;
		ctrl_axi_awready	: out std_logic;
		ctrl_axi_wdata	: in std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		ctrl_axi_wstrb	: in std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0);
		ctrl_axi_wvalid	: in std_logic;
		ctrl_axi_wready	: out std_logic;
		ctrl_axi_bresp	: out std_logic_vector(1 downto 0);
		ctrl_axi_bvalid	: out std_logic;
		ctrl_axi_bready	: in std_logic;
		ctrl_axi_araddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		ctrl_axi_arprot	: in std_logic_vector(2 downto 0);
		ctrl_axi_arvalid	: in std_logic;
		ctrl_axi_arready	: out std_logic;
		ctrl_axi_rdata	: out std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		ctrl_axi_rresp	: out std_logic_vector(1 downto 0);
		ctrl_axi_rvalid	: out std_logic;
		ctrl_axi_rready	: in std_logic;
      
      -- Static configuration
      local_mac        : in  std_logic_vector(47 downto 0);
      --
      -- GT reference clock
      gt_ref_clk       : in  std_logic;                                -- 156.25MHz
      
      gth_status_vector : in std_logic_vector(15 downto 0);
      gth_resetdone     : in std_logic;
      
      an_configuration_vector : out std_logic_vector(15 downto 0) := x"0000";
      an_adv_config_vector : out std_logic_vector(15 downto 0) := x"0020";
      an_restart_config    : out std_logic := '0';
      an_interrupt    : in std_logic;
      
    
      sysClk125   : in  std_logic;
      sysClk62    : in  std_logic;
      
      
      
      
      -- GMII PHY Interface
      gmiiRxDv        : in  sl                  := '0';
      gmiiRxEr        : in  sl                  := '0';
      gmiiRxd         : in  slv(7 downto 0)     := (others => '0');
      gmiiTxEn        : out sl;
      gmiiTxEr        : out sl;
      gmiiTxd         : out slv(7 downto 0);
      
      --
      -- AXI-Stream TX Interface
      s_core_tx_tdata  : in  std_logic_vector(127 downto 0);
      s_core_tx_tuser  : in  std_logic_vector(1 downto 0);
      s_core_tx_tkeep  : in  std_logic_vector(15 downto 0);
      s_core_tx_tlast  : in  std_logic;
      s_core_tx_tvalid : in  std_logic;
      s_core_tx_tready : out std_logic;
      --
      -- AXI-Stream RX Interface
      m_core_rx_tdata  : out std_logic_vector(127 downto 0);
      m_core_rx_tuser  : out std_logic_vector(1 downto 0);
      m_core_rx_tkeep  : out std_logic_vector(15 downto 0);
      m_core_rx_tlast  : out std_logic;
      m_core_rx_tvalid : out std_logic;
      m_core_rx_tready : in  std_logic
      
      );
end gig_ethernet_mac_uplus;
---------------------------------------------------------------------------------------------------
architecture rtl of gig_ethernet_mac_uplus is

   constant TPD_G             : time                   := 1 ns;

   -- GT Clocking primitives interconnect
   signal localMacSync       : std_logic_vector(47 downto 0);
   signal clk_fb, clk_fb_g  : std_logic;
   signal gt_clk      : std_logic;
   signal gt_clk_bufg : std_logic;
   signal sysRst125   : std_logic;
   signal sysClk125b  : std_logic;
   signal sysClk62b  : std_logic;
   signal sysRst62    : std_logic;
   
   
   signal ethConfig          :  EthMacConfigType;
   signal ethStatus          :  EthMacStatusType;
   signal core_rst         :   std_logic;
   -- AXI-Stream Interface
   signal coreRxAxisMaster : AxiStreamMasterType;  -- data to be transmitted
   signal coreRxAxisSlave  : AxiStreamSlaveType;   -- AXI-Stream ready
   signal coreTxAxisMaster : AxiStreamMasterType;  -- received data
   signal coreTxAxisSlave  : AxiStreamSlaveType;   -- AXI-Stream ready
---------------------------------------------------------------------------------------------------
begin
 regmap_v1_0_S00_AXI_inst : entity work.regmap_v1_0_S00_AXI
	generic map (
		C_S_AXI_DATA_WIDTH	=> C_S00_AXI_DATA_WIDTH,
		C_S_AXI_ADDR_WIDTH	=> C_S00_AXI_ADDR_WIDTH
	)
	port map (
		S_AXI_ACLK	=> core_clk,
		sysClk125  => sysClk125,
		
		ethConfig => ethConfig,
		ethStatus => ethStatus,
		
		an_configuration_vector => an_configuration_vector,
		an_adv_config_vector => an_adv_config_vector,
		
		S_AXI_ARESETN	=> core_nrst,
		S_AXI_AWADDR	=> ctrl_axi_awaddr,
		S_AXI_AWPROT	=> ctrl_axi_awprot,
		S_AXI_AWVALID	=> ctrl_axi_awvalid,
		S_AXI_AWREADY	=> ctrl_axi_awready,
		S_AXI_WDATA	    => ctrl_axi_wdata,
		S_AXI_WSTRB	    => ctrl_axi_wstrb,
		S_AXI_WVALID	=> ctrl_axi_wvalid,
		S_AXI_WREADY	=> ctrl_axi_wready,
		S_AXI_BRESP	    => ctrl_axi_bresp,
		S_AXI_BVALID	=> ctrl_axi_bvalid,
		S_AXI_BREADY	=> ctrl_axi_bready,
		S_AXI_ARADDR	=> ctrl_axi_araddr,
		S_AXI_ARPROT	=> ctrl_axi_arprot,
		S_AXI_ARVALID	=> ctrl_axi_arvalid,
		S_AXI_ARREADY	=> ctrl_axi_arready,
		S_AXI_RDATA	    => ctrl_axi_rdata,
		S_AXI_RRESP	    => ctrl_axi_rresp,
		S_AXI_RVALID	=> ctrl_axi_rvalid,
		S_AXI_RREADY	=> ctrl_axi_rready
	);

   ------------------------------------------------------------------------------------------------
   -- Resynchronize core_rst to Ethernet core clock domains using XPM
   ------------------------------------------------------------------------------------------------
   core_rst <= not core_nrst;
   u_eth_clk_125_rst_sync : xpm_cdc_sync_rst
      generic map (
         DEST_SYNC_FF => 3
         )
      port map (
         dest_rst => sysRst125,
         dest_clk => sysClk125,
         src_rst  => not core_rst);

   u_eth_clk_62_rst_sync : xpm_cdc_sync_rst
      generic map (
         DEST_SYNC_FF => 3
         )
      port map (
         dest_rst => sysRst62,
         dest_clk => sysClk62,
         src_rst  => core_rst);

   ------------------------------------------------------------------------------------------------
   -- Gigabit ethernet customized from surf library
   u_GigEthGthUltraScaleCustom : entity work.GigEthGthUltraScaleCustom
      generic map (
         TPD_G                => 1 ns,
         DEBUG_G              => DEBUG_G,
         INT_PIPE_STAGES_G    => 1,        -- left as default
         PIPE_STAGES_G        => 1,        -- left as default
         FIFO_ADDR_WIDTH_G    => 12,       -- left as default
         SYNTH_MODE_G         => SYNTH_MODE_G,
         MEMORY_TYPE_G        => MEMORY_TYPE_G,  -- left as default
         JUMBO_G              => false,
         PAUSE_EN_G           => true,
         ROCEV2_EN_G          => false,    -- left as default
         PHY_TYPE_G           => PHY_TYPE_G,
         AN_ADV_CONFIG_INIT_G => AN_ADV_CONFIG_INIT_G)
      port map (
         --
         core_clk    => core_clk,
         core_rst    => core_rst,
         dmaIbMaster => coreRxAxisMaster,
         dmaIbSlave  => coreRxAxisSlave,
         dmaObMaster => coreTxAxisMaster,
         dmaObSlave  => coreTxAxisSlave,
         
         gth_status_vector => gth_status_vector,
         gth_resetdone => gth_resetdone,
         
         ethConfig => ethConfig,
         ethStatus => ethStatus,
         
         -- GMII PHY Interface
         gmiiRxDv        => gmiiRxDv,
         gmiiRxEr        => gmiiRxEr,
         gmiiRxd         => gmiiRxd,
         gmiiTxEn        => gmiiTxEn,
         gmiiTxEr        => gmiiTxEr,
         gmiiTxd         => gmiiTxd,
         --
         gtrefclk    => gt_ref_clk,
         sysClk125   => sysClk125,
         sysRst125   => sysRst125,
         sysClk62    => sysClk62,
         sysRst62    => sysRst62
         );

   ------------------------------------------------------------------------------------------------
   -- Wrap AXI-Stream DMA Interface
   coreTxAxisMaster.tdata(s_core_tx_tdata'range) <= s_core_tx_tdata;
   coreTxAxisMaster.tuser(s_core_tx_tuser'range) <= s_core_tx_tuser;
   coreTxAxisMaster.tkeep(s_core_tx_tkeep'range) <= s_core_tx_tkeep;
   coreTxAxisMaster.tlast                        <= s_core_tx_tlast;
   coreTxAxisMaster.tvalid                       <= s_core_tx_tvalid;
   s_core_tx_tready                              <= coreTxAxisSlave.tready;
   --
   m_core_rx_tdata                               <= coreRxAxisMaster.tdata(m_core_rx_tdata'range);
   m_core_rx_tuser                               <= coreRxAxisMaster.tuser(m_core_rx_tuser'range);
   m_core_rx_tkeep                               <= coreRxAxisMaster.tkeep(m_core_rx_tkeep'range);
   m_core_rx_tlast                               <= coreRxAxisMaster.tlast;
   m_core_rx_tvalid                              <= coreRxAxisMaster.tvalid;
   coreRxAxisSlave.tready                        <= m_core_rx_tready;
   
   
   
      
end rtl;
