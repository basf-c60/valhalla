"""Rule-based instruction comments, using the symbol table and routine titles."""
import re
from symbols import SYM, ROM

REG8 = {'A', 'B', 'C', 'D', 'E', 'H', 'L', 'I', 'R', 'IXh', 'IXl', 'IYh', 'IYl'}
CONDS = {'Z': 'if the result is zero', 'NZ': 'if the result is not zero', 'C': 'if there is a carry',
         'NC': 'if there is no carry', 'P': 'if the result is positive', 'M': 'if the result is negative',
         'PE': 'if parity is even', 'PO': 'if parity is odd'}

def name(addr, titles):
    if addr in SYM:
        return SYM[addr]
    if addr < 16384:
        return ROM.get(addr, f'ROM address {addr}')
    if 16384 <= addr < 22528:
        return f'display file address {addr}'
    if 22528 <= addr < 23296:
        return f'attribute file address {addr}'
    return None

def ref(addr, titles):
    """Text for a CALL/JP target."""
    if addr in titles:
        return titles[addr][0][0].lower() + titles[addr][0][1:] + f' (#R{addr})'
    if addr < 16384:
        return ROM.get(addr, f'ROM address {addr}')
    return f'#R{addr}'

def comment(addr, text, titles, prev=None, cmp_val=None, code=None):
    t = text
    op, _, args = t.partition(' ')
    a = args.split(',') if args else []
    num = lambda s: int(s) if s.isdigit() else None
    if op == 'LD':
        dst, src = a[0], ','.join(a[1:])
        m = re.fullmatch(r'\((\d+)\)', src)
        if m:
            n = int(m.group(1)); nm = name(n, titles)
            return f'{dst}={nm}' if nm else f'{dst}=contents of {n}'
        m = re.fullmatch(r'\((\d+)\)', dst)
        if m:
            n = int(m.group(1)); nm = name(n, titles)
            if code is not None and n in code:
                return f'Store {src} as the operand at {n} (self-modifying code)'
            return f'Store {src} in {nm}' if nm else f'Store {src} at {n}'
        if dst == '(HL)':
            return f'Store {src} at HL'
        if src.isdigit():
            n = int(src)
            nm = name(n, titles) if n > 255 else None
            if dst in ('HL', 'DE', 'BC', 'IX', 'IY', 'SP') and n > 255:
                if nm:
                    return f'{dst}={nm}' if not nm.startswith('ROM') else f'{dst}={n}'
                if n in titles:
                    return f'{dst}=#R{n}'
                return f'{dst}={n}'
            return f'{dst}={n}'
        if src == '(HL)':
            return f'{dst}=byte at HL'
        if dst == '(HL)':
            return f'Store {src} at HL'
        if src in ('(DE)', '(BC)'):
            return f'{dst}=byte at {src[1:-1]}'
        if dst in ('(DE)', '(BC)'):
            return f'Store {src} at {dst[1:-1]}'
        m = re.fullmatch(r'\((I[XY])([+-]\d+)\)', src)
        if m:
            return f'{dst}=byte at {m.group(1)}{m.group(2)}'
        m = re.fullmatch(r'\((I[XY])([+-]\d+)\)', dst)
        if m:
            return f'Store {src} at {m.group(1)}{m.group(2)}'
        return f'{dst}={src}'
    if op in ('INC', 'DEC'):
        verb = 'Increment' if op == 'INC' else 'Decrement'
        if args == '(HL)':
            return f'{verb} the byte at HL'
        m = re.fullmatch(r'\((I[XY])([+-]\d+)\)', args)
        if m:
            return f'{verb} the byte at {m.group(1)}{m.group(2)}'
        return f'{verb} {args}'
    if op == 'CP':
        v = num(args)
        if v is not None:
            ch = f' ("{chr(v)}")' if 33 <= v < 127 and chr(v) not in '"\\' else ''
            return f'Is it {v}{ch}?'
        return f'Compare with {args}'
    if op in ('JR', 'JP', 'CALL', 'DJNZ'):
        if args.startswith('('):
            return f'Jump to the address in {args[1:-1]}'
        cond = None
        if ',' in args:
            cond, tg = args.split(',')
        else:
            tg = args
        tg = int(tg)
        r = ref(tg, titles)
        if op == 'DJNZ':
            return f'Loop back (#R{tg})' if tg < addr else f'Decrement B and jump to #R{tg} if not zero'
        if op == 'CALL' and not cond:
            return f'Call {r}'
        if cond:
            cw = CONDS[cond]
            if prev and prev.startswith('CP ') and cond in ('Z', 'NZ', 'C', 'NC'):
                v = prev[3:]
                cw = {'Z': 'if so', 'NZ': 'if not', 'C': f'if it is less than {v}', 'NC': f'if it is {v} or more'}[cond]
            elif prev and prev.startswith('BIT ') and cond in ('Z', 'NZ'):
                cw = {'Z': 'if the bit is reset', 'NZ': 'if the bit is set'}[cond]
            elif prev and (prev.startswith('AND ') or prev.startswith('OR ')) and cond in ('Z', 'NZ'):
                cw = {'Z': 'if the result is zero', 'NZ': 'if the result is not zero'}[cond]
            if op == 'CALL':
                return f'Call {r} {cw}'
            if tg in titles and tg != addr:
                return f'Jump to {r} {cw}'
            return f'Jump to #R{tg} {cw}' if tg >= 16384 else f'Jump to {r} {cw}'
        if tg < addr and tg > addr - 128 and tg not in titles:
            return f'Loop back (#R{tg})'
        return f'Jump to {r}' if tg in titles else (f'Jump to #R{tg}' if tg >= 16384 else f'Jump to {r}')
    if op == 'RET':
        if args and prev and prev.startswith('CP ') and args in ('Z', 'NZ', 'C', 'NC'):
            v = prev[3:]
            return 'Return ' + {'Z': 'if so', 'NZ': 'if not', 'C': f'if it is less than {v}', 'NC': f'if it is {v} or more'}[args]
        if args and prev and prev.startswith('BIT ') and args in ('Z', 'NZ'):
            return 'Return ' + {'Z': 'if the bit is reset', 'NZ': 'if the bit is set'}[args]
        return 'Return' + (' ' + CONDS[args] if args else '')
    if op == 'RST':
        n = int(args)
        if n == 16:
            return 'Print the character in A'
        if n == 56:
            return 'Data byte 255 (read by the ROM DRAW routine as part of the shape data)' if False else 'Call the ROM interrupt routine (scans the keyboard)'
        return f'Call {ROM.get(n, "RST " + args)}'
    if op == 'PUSH':
        return f'Save {args}'
    if op == 'POP':
        return f'Restore {args}'
    if op in ('ADD', 'ADC', 'SUB', 'SBC'):
        if op in ('ADD', 'ADC'):
            d, s = a if len(a) == 2 else ('A', a[0])
            c = ' plus carry' if op == 'ADC' else ''
            if s == d:
                return f'{d}={d}*2' + (' plus carry' if c else '')
            return f'{d}={d}+{s}{c}'
        d, s = a if len(a) == 2 else ('A', a[0])
        c = ' minus carry' if op == 'SBC' else ''
        return f'{d}={d}-{s}{c}'
    if op == 'AND':
        v = num(args)
        if v is not None:
            return f'Keep bits {", ".join(str(b) for b in range(8) if v >> b & 1)} of A' if v not in (0,) else 'A=0'
        if args == 'A':
            return 'Clear the carry flag (A is unchanged)'
        return f'A=A AND {args}'
    if op == 'OR':
        if args == 'A':
            return 'Set the zero flag if A is 0'
        v = num(args)
        if v is not None:
            return f'Set bits {", ".join(str(b) for b in range(8) if v >> b & 1)} of A'
        return f'A=A OR {args}'
    if op == 'XOR':
        if args == 'A':
            return 'A=0'
        v = num(args)
        if v is not None:
            return f'Flip bits {", ".join(str(b) for b in range(8) if v >> b & 1)} of A'
        return f'A=A XOR {args}'
    if op in ('BIT', 'SET', 'RES'):
        b, tgt = a[0], ','.join(a[1:])
        where = tgt
        m = re.fullmatch(r'\((I[XY])([+-]\d+)\)', tgt)
        if m:
            base = 53940 if m.group(1) == 'IX' else 23610
            n = base + int(m.group(2))
            nm = SYM.get(n)
            where = f'{nm} ({tgt})' if nm and (m.group(1) == 'IY' or True) else tgt
        elif tgt == '(HL)':
            where = 'the byte at HL'
        if op == 'BIT':
            return f'Test bit {b} of {where}'
        if op == 'SET':
            return f'Set bit {b} of {where}'
        return f'Reset bit {b} of {where}'
    if op in ('RLCA', 'RRCA', 'RLA', 'RRA'):
        return {'RLCA': 'Rotate A left', 'RRCA': 'Rotate A right', 'RLA': 'Rotate A left through the carry flag',
                'RRA': 'Rotate A right through the carry flag'}[op]
    if op in ('RL', 'RR', 'RLC', 'RRC', 'SLA', 'SRA', 'SRL'):
        what = {'RL': 'Rotate {} left through the carry flag', 'RR': 'Rotate {} right through the carry flag',
                'RLC': 'Rotate {} left', 'RRC': 'Rotate {} right', 'SLA': 'Shift {} left',
                'SRA': 'Shift {} right (keeping the sign bit)', 'SRL': 'Shift {} right'}[op]
        return what.format('the byte at HL' if args == '(HL)' else args)
    simple = {
        'NOP': 'Do nothing', 'DI': 'Disable interrupts', 'EI': 'Enable interrupts', 'EXX': 'Exchange register sets',
        'CPL': 'A=255-A', 'NEG': 'A=-A', 'SCF': 'Set the carry flag', 'CCF': 'Complement the carry flag',
        'LDIR': 'Copy the block', 'LDDR': 'Copy the block (backwards)', 'LDI': 'Copy a byte from HL to DE',
        'LDD': 'Copy a byte from HL to DE (backwards)', 'HALT': 'Wait for an interrupt', 'DAA': 'Decimal adjust A',
        'CPIR': 'Search the block', 'RLD': 'Rotate digits left between A and (HL)', 'RRD': 'Rotate digits right between A and (HL)',
    }
    if op in simple:
        return simple[op]
    if op == 'EX':
        if args == 'DE,HL':
            return 'Exchange DE and HL'
        if args == "AF,AF'":
            return "Exchange AF and AF'"
        if args.startswith('(SP)'):
            return f'Exchange {args.split(",")[1]} with the return address on the stack'
    if op == 'IM':
        return f'Select interrupt mode {args}'
    if op == 'OUT':
        return 'Send A to the port'
    if op == 'IN':
        return 'Read the port'
    return ''
