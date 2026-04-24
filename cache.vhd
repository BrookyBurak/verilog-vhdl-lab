library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Cache is
	generic (
		ADDR_WIDTH : natural := 10;
		DATA_WIDTH : natural := 32;
		LINE_COUNT : natural := 16
	);
	port (
		clk         : in  std_logic;
		reset       : in  std_logic;
		readEnable  : in  std_logic;
		writeEnable : in  std_logic;
		addr        : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
		dataIn      : in  std_logic_vector(DATA_WIDTH-1 downto 0);
		dataOut     : out std_logic_vector(DATA_WIDTH-1 downto 0);
		hit         : out std_logic
	);
end Cache;

architecture Behavioral of Cache is
	function clog2(n : natural) return natural is
		variable result : natural := 0;
		variable value  : natural := n - 1;
	begin
		while value > 0 loop
			result := result + 1;
			value := value / 2;
		end loop;
		return result;
	end function;

	constant INDEX_BITS : natural := clog2(LINE_COUNT);
	constant TAG_BITS   : natural := ADDR_WIDTH - INDEX_BITS;

	type data_array_t is array (0 to LINE_COUNT-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
	type tag_array_t  is array (0 to LINE_COUNT-1) of std_logic_vector(TAG_BITS-1 downto 0);

	signal cache_data  : data_array_t := (others => (others => '0'));
	signal cache_tag   : tag_array_t  := (others => (others => '0'));
	signal cache_valid : std_logic_vector(LINE_COUNT-1 downto 0) := (others => '0');
begin
	assert LINE_COUNT > 1
		report "LINE_COUNT must be greater than 1"
		severity failure;

	assert ADDR_WIDTH > INDEX_BITS
		report "ADDR_WIDTH must be greater than cache index width"
		severity failure;

	process (clk, reset)
		variable line_index : integer;
		variable addr_tag   : std_logic_vector(TAG_BITS-1 downto 0);
	begin
		if reset = '1' then
			cache_data  <= (others => (others => '0'));
			cache_tag   <= (others => (others => '0'));
			cache_valid <= (others => '0');
		elsif rising_edge(clk) then
			line_index := to_integer(unsigned(addr(INDEX_BITS-1 downto 0)));
			addr_tag   := addr(ADDR_WIDTH-1 downto INDEX_BITS);

			if writeEnable = '1' then
				cache_data(line_index)  <= dataIn;
				cache_tag(line_index)   <= addr_tag;
				cache_valid(line_index) <= '1';
			end if;
		end if;
	end process;

	process (all)
		variable line_index : integer;
		variable addr_tag   : std_logic_vector(TAG_BITS-1 downto 0);
	begin
		dataOut <= (others => '0');
		hit <= '0';

		line_index := to_integer(unsigned(addr(INDEX_BITS-1 downto 0)));
		addr_tag   := addr(ADDR_WIDTH-1 downto INDEX_BITS);

		if readEnable = '1' and
		   cache_valid(line_index) = '1' and
		   cache_tag(line_index) = addr_tag then
			dataOut <= cache_data(line_index);
			hit <= '1';
		end if;
	end process;
end Behavioral;

