extern short megacall(int, int, int, char, char, char, long long, int, short);

short megacall(int x, int y, int z, char a, char b, char c, long long delta, int omega, short eps) {
    return (short) ((x / y + z) * (a + b - c) + (short) (delta % omega) / eps);
}