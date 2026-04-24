library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Memory is
    generic (
        ADDR_WIDTH : natural := 10;
        DATA_WIDTH : natural := 32;
        MEM_DEPTH  : natural := 1024
    );
    port (
        clk         : in  std_logic;
        reset       : in  std_logic;
        readEnable  : in  std_logic;
        writeEnable : in  std_logic;
        addr        : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        dataIn      : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        dataOut     : out std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end Memory;

architecture Behavioral of Memory is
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

    constant INDEX_BITS : natural := clog2(MEM_DEPTH);

    type memory_array_t is array (0 to MEM_DEPTH-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    signal instruction_memory : memory_array_t := (others => (others => '0'));
    signal data_memory        : memory_array_t := (others => (others => '0'));
begin
    assert MEM_DEPTH > 1
        report "MEM_DEPTH must be greater than 1"
        severity failure;

    assert ADDR_WIDTH >= INDEX_BITS + 1
        report "ADDR_WIDTH must be at least INDEX_BITS + 1"
        severity failure;

    process (clk, reset)
        variable addr_index : integer;
    begin
        if reset = '1' then
            instruction_memory <= (others => (others => '0'));
            data_memory <= (others => (others => '0'));
        elsif rising_edge(clk) then
            addr_index := to_integer(unsigned(addr(INDEX_BITS-1 downto 0)));

            if writeEnable = '1' then
                if addr(ADDR_WIDTH-1) = '0' then
                    instruction_memory(addr_index) <= dataIn;
                else
                    data_memory(addr_index) <= dataIn;
                end if;
            end if;
        end if;
    end process;

    process (all)
        variable addr_index : integer;
    begin
        dataOut <= (others => '0');

        if readEnable = '1' then
            addr_index := to_integer(unsigned(addr(INDEX_BITS-1 downto 0)));
            if addr(ADDR_WIDTH-1) = '0' then
                dataOut <= instruction_memory(addr_index);
            else
                dataOut <= data_memory(addr_index);
            end if;
        end if;
    end process;
end Behavioral;
