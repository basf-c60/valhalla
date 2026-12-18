"""Parse the BASIC variable area of a 64K memory dict-like (bytes starting at 0)."""
def parse(mem, start=44378, end=53350):
    a = start
    res = {}
    while a < end and mem[a] != 0x80:
        t = mem[a]; kind = t >> 5; letter = chr((t & 31) + 96)
        if kind == 0b011:   # single letter number
            res[letter] = (a, 'num', a + 1); a += 6
        elif kind == 0b010:  # string
            n = mem[a+1] + 256*mem[a+2]; res[letter+'$'] = (a, 'str', a+3, n); a += 3 + n
        elif kind in (0b100, 0b110):  # numeric / char array
            ln = mem[a+1] + 256*mem[a+2]; nd = mem[a+3]
            dims = [mem[a+4+2*i] + 256*mem[a+5+2*i] for i in range(nd)]
            res[letter + ('$' if kind == 0b110 else '()')] = (a, 'arr', a+4+2*nd, dims); a += 3 + ln
        elif kind == 0b101:  # multi-letter number
            b = a + 1; name = chr((t & 31)+96)
            while mem[b] & 0x80 == 0: name += chr(mem[b]); b += 1
            name += chr(mem[b] & 0x7f); res[name] = (a, 'num', b+1); a = b + 6
        elif kind == 0b111:  # FOR variable
            res[letter+'(for)'] = (a, 'for', a+1); a += 19
        else:
            break
    return res
