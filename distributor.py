WIDTH = 9
START = 1 << (WIDTH - 1)
Y_BY_STATE = {
    0b100000000: 3, 0b001000000: 2, 0b000010000: 1,
    0b000000100: 2, 0b000000001: 3, 0b010000000: 1,
    0b000100000: 2, 0b000001000: 3, 0b000000010: 2,
}


def shift_right_2(q):
    return ((q & 0b11) << (WIDTH - 2)) | (q >> 2)


def run(steps=9):
    q, out = START, []
    for _ in range(steps):
        out.append(Y_BY_STATE[q])
        q = shift_right_2(q)
    return out


if __name__ == "__main__":
    print(*run())
