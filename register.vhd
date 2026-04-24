library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RegisterFile is
    generic (
        DATA_WIDTH : natural := 32;
        REG_COUNT  : natural := 32
    );
    port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        write_ctrl : in  std_logic;
        rs1        : in  std_logic_vector(4 downto 0);
        rs2        : in  std_logic_vector(4 downto 0);
        rd         : in  std_logic_vector(4 downto 0);
        dataIn     : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        rv1        : out std_logic_vector(DATA_WIDTH-1 downto 0);
        rv2        : out std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end RegisterFile;

architecture Behavioral of RegisterFile is
    type register_array_t is array (0 to REG_COUNT-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    signal regs : register_array_t := (others => (others => '0'));
begin
    rv1 <= regs(to_integer(unsigned(rs1)));
    rv2 <= regs(to_integer(unsigned(rs2)));

    process (clk, reset)
        variable rd_index : integer;
    begin
        if reset = '1' then
            regs <= (others => (others => '0'));
        elsif rising_edge(clk) then
            if write_ctrl = '1' then
                rd_index := to_integer(unsigned(rd));
                if rd_index /= 0 then
                    regs(rd_index) <= dataIn;
                end if;
            end if;
        end if;
    end process;
end Behavioral;
