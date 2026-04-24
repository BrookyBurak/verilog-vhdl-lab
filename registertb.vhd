library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity registertb is
end registertb;

architecture Behavioral of registertb is
    constant CLK_PERIOD : time := 10 ns;

    signal clk        : std_logic := '0';
    signal reset      : std_logic := '1';
    signal write_ctrl : std_logic := '0';
    signal rs1        : std_logic_vector(4 downto 0) := (others => '0');
    signal rs2        : std_logic_vector(4 downto 0) := (others => '0');
    signal rd         : std_logic_vector(4 downto 0) := (others => '0');
    signal dataIn     : std_logic_vector(31 downto 0) := (others => '0');
    signal rv1        : std_logic_vector(31 downto 0);
    signal rv2        : std_logic_vector(31 downto 0);
begin
    uut : entity work.RegisterFile
        port map (
            clk        => clk,
            reset      => reset,
            write_ctrl => write_ctrl,
            rs1        => rs1,
            rs2        => rs2,
            rd         => rd,
            dataIn     => dataIn,
            rv1        => rv1,
            rv2        => rv2
        );

    clk <= not clk after CLK_PERIOD / 2;

    stimulus : process
    begin
        reset <= '1';
        write_ctrl <= '0';
        wait for 2 * CLK_PERIOD;

        reset <= '0';

        rd <= "00001";
        dataIn <= x"12345678";
        write_ctrl <= '1';
        wait for CLK_PERIOD;

        rd <= "00010";
        dataIn <= x"89ABCDEF";
        wait for CLK_PERIOD;

        write_ctrl <= '0';
        rs1 <= "00001";
        rs2 <= "00010";
        wait for CLK_PERIOD;

        assert rv1 = x"12345678"
            report "rv1 readback failed"
            severity failure;

        assert rv2 = x"89ABCDEF"
            report "rv2 readback failed"
            severity failure;

        rd <= "00000";
        dataIn <= x"FFFFFFFF";
        write_ctrl <= '1';
        wait for CLK_PERIOD;

        write_ctrl <= '0';
        rs1 <= "00000";
        wait for CLK_PERIOD;

        assert rv1 = x"00000000"
            report "x0 register must remain zero"
            severity failure;

        report "Register testbench completed successfully" severity note;
        wait;
    end process;
end Behavioral;