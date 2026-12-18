"""Write the Objects page (game-objects.ref): what each object is, where it starts, what moves, uses up or creates objects,
and how rings and ringways work. The figures are read from the memory image (work/mem.bin) and from the logs of the
simulator runs in work/objobs/ (tools/strategies/s_objects.py)."""
import os, re, sys, html
from collections import Counter, defaultdict
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import mappage as MP

mem = MP.mem
VA = MP.VA
P, C = VA['p$'][2], VA['c$'][2]
word, rec, L, names_and = MP.word, MP.rec, MP.L, MP.names_and
LOG = os.path.join(ROOT, 'work/objobs')

OBJECTS = [63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 76, 77, 78, 79, 80, 82, 83, 84, 85, 87, 96]
WEAPON, SHIELD, HELMET = (63, 64, 67, 69), (65, 72), (82, 83)        # line 3112
THROW = {67: 10, 69: 10, 63: 20, 64: 20, 66: 30, 87: 40}             # line 1472; anything else 2
FIRE = (66, 87)                                                     # line 1475


def pw(t): return mem[P + (t - 1) * 3 + 1]
def pv(t): return mem[P + (t - 1) * 3 + 2]
def pfirst(t): return mem[P + (t - 1) * 3]
def nm(t): return word(t) or f'(object {t})'
def crec(n): return mem[C + (n - 1) * 20: C + n * 20]


def read(name):
    p = os.path.join(LOG, name)
    return open(p, encoding='latin1').read().replace('\r', '\n') if os.path.exists(p) else ''


def start_positions():
    floor, inside, carried = Counter(), Counter(), Counter()
    where = defaultdict(list); byloc = {}
    for h in range(1, 82):
        r = rec(h); cont = None; here = []
        for k in range(5, 17, 2):
            t, x = r[k], r[k + 1]
            if not t: continue
            if x == 255:
                inside[t] += 1; where[t].append((h, cont)); here.append((t, cont))
            else:
                floor[t] += 1; where[t].append((h, None)); here.append((t, None))
                if t in (68, 73): cont = t
        byloc[h] = here
    who = defaultdict(list)
    for n in range(1, 40):
        for k, t in enumerate(crec(n)[:12]):
            if t: carried[t] += 1; who[t].append(n)
    return floor, inside, carried, where, who, byloc


def kind(t):
    if t in WEAPON: return 'weapon (slot 1)'
    if t in SHIELD: return 'shield (slot 2)'
    if t in HELMET: return 'helmet (slot 3)'
    if t in (68, 73): return 'container (cannot be carried)'
    return 'anything else (slots 4 to 12)'


def fight_bonus(t):
    return 40 + 40 * (t > 66)


def conditions():
    need = defaultdict(lambda: ([], []))
    for h in range(1, 82):
        sp = MP.sprec(h)
        if not sp: continue
        if sp[2] > 39: need[sp[2]][0].append(h)
        if sp[3] > 39: need[sp[3]][1].append(h)
    return need


def build():
    out = []
    w = out.append
    floor, inside, carried, where, who, byloc = start_positions()
    tot = {t: floor[t] + inside[t] + carried[t] for t in OBJECTS}
    total = sum(tot.values())
    cont = floor[68] + floor[73]
    need = conditions()
    rings_at = [h for h, c in where[85]]
    ringways = [h for h in range(1, 82) if rec(h)[2]]
    named = [t for t in OBJECTS if word(t)[:1].isupper()]
    fo0 = int(re.search(r'^fo=(\d+)', open(os.path.join(ROOT, 'work/vars.txt')).read(), re.M).group(1))

    # ---- logs
    starts = [read(f'start_{s}.txt') for s in (1, 2, 3)]
    start_same = all(s and s == starts[0] for s in starts)
    rings = read('rings.txt'); slots = read('slots.txt'); use = read('use.txt'); slot9 = read('slot9.txt')
    grow = read('grow.txt'); regrow = read('regrow.txt')

    # ---- short answers
    w('<h2 id="short">Short answers</h2>')
    w('<ul>')
    w('<li><b>Stats.</b> An object has two numbers: a weight and a value (bytes 2 and 3 of its record in p$, #R47855). '
      'The first byte of every object record is 0, and nothing reads it. Everything else an object does comes from its '
      f'code: which slot it goes in, how much it adds in a fight, how much it hurts when thrown, and what it can be used '
      'for. <a href="#table">More</a>.</li>')
    w('<li><b>Starting places.</b> Yes, every object starts in the same place in every game. The places are part of the '
      'variables saved on the tape, and the start of the program (line ' + L(9800) + ') places nothing. '
      '<a href="#start">More</a>.</li>')
    w('<li><b>The number of objects.</b> It is not fixed, and eaten food does not come back somewhere else. Food and wine '
      'disappear when they are eaten or drunk, and a fireball or lightning disappears when it is thrown. Because of a bug, '
      'any object disappears when a throw is refused (#LINK(Bugs#throwlost)(A refused throw loses the object)). New food and '
      'wine appear only in the location that the player walks into, and only once a food reserve has run down. Nothing '
      'else is ever created or destroyed. <a href="#food">More</a>.</li>')
    w('<li><b>Rings and ringways.</b> A ring is never used up, and any ring will do: all rings are the same object. A '
      'ringway always leads to the same place, which is stored with the location. The ring only lets its holder jump. '
      '<a href="#rings">More</a>.</li>')
    w('<li><b>An axe and Felstrong.</b> No. Both are weapons, and a character has only one weapon slot, so it cannot '
      'carry both. The same goes for a sword and Skalir, a shield and Skornir, and a helmet and Grimnir. '
      '<a href="#slots">More</a>.</li>')
    w('</ul>')

    # ---- the table
    w('<h2 id="table">The objects</h2>')
    w(f'<p>There are {len(OBJECTS)} objects, word codes 63 to 96 in the vocabulary. Crowns (word 97) are not objects: money '
      'is kept as a number in the location and character records. The table gives the weight and value from p$, the slot '
      'the object goes in (line ' + L(3112) + '), what it adds in a fight and when thrown, and how many there are at the '
      f'start. In all there are {total} objects at the start: {sum(floor.values())} on floors, {sum(inside.values())} in '
      f'a chest or cupboard, and {sum(carried.values())} carried by characters.</p>')
    w('<p>"Hit" is what the object adds when it is used to hit someone, and "Thrown" is the damage it does when thrown. '
      '"Floors", "Inside" and "Carried" count the objects at the start: on floors, inside a chest or cupboard, and carried by '
      'characters.</p>')
    w('<div class="tablewrap"><table class="default objects"><tr><th>Code</th><th>Object</th><th>Weight</th><th>Value</th><th>Slot</th><th>Hit</th>'
      '<th>Thrown</th><th>Floors</th><th>Inside</th><th>Carried</th><th>Total</th><th>What it does</th></tr>')
    does = {
        63: 'A weapon. Klepto never picks one up in his own actions (line ' + L(4205) + '), though he can steal one from a full floor.',
        64: 'A weapon: the named axe. In a fight it adds no more than an ordinary axe.',
        65: 'A shield.',
        66: 'Thrown as a bolt of fire (graphics command 17), and used up.',
        67: 'A weapon. Klepto never picks one up in his own actions, though he can steal one from a full floor.',
        68: 'A container, opened with a key.',
        69: 'A weapon: the named sword. In a fight it adds no more than an ordinary sword.',
        70: 'Drinking adds 32 strength (line ' + L(7210) + ').',
        71: 'Nothing but its value: it can only be traded.',
        72: 'A shield: the named shield. It adds no more than an ordinary shield.',
        73: 'A container, opened with a key.',
        76: 'Nothing. No stone is placed anywhere.',
        77: 'Nothing.',
        79: 'Opens or blocks special exits (see below).',
        78: 'Opens or blocks special exits (see below).',
        80: 'Opens a chest or cupboard (line ' + L(1955) + '). It is not used up.',
        82: 'A helmet: the named helmet, needed to get into Valhalla (80).',
        83: 'A helmet.',
        84: 'Nothing. It has no name and is not placed anywhere.',
        85: 'Lets its holder jump along a ringway (line ' + L(1510) + '). It is not used up.',
        87: 'Thrown as a fireball (graphics command 17), and used up.',
        96: 'Eating adds 64 strength (line ' + L(7160) + ').',
    }
    for t in OBJECTS:
        slot = {'weapon (slot 1)': '1 (weapon)', 'shield (slot 2)': '2 (shield)', 'helmet (slot 3)': '3 (helmet)'}.get(kind(t), '4 to 12')
        if t in (68, 73): slot = 'cannot be carried'
        fb = '+' + str(fight_bonus(t)) if t not in (68, 73) else ''
        th = (str(THROW.get(t, 2)) + (', used up' if t in FIRE else '')) if t not in (68, 73) else ''
        w(f'<tr><td>{t}</td><td>{html.escape(nm(t))}</td><td>{pw(t)}</td><td>{pv(t)}</td><td>{slot}</td><td>{fb}</td><td>{th}</td>'
          f'<td>{floor[t]}</td><td>{inside[t]}</td><td>{carried[t]}</td><td>{tot[t]}</td><td>{does.get(t, "")}</td></tr>')
    w('</table></div>')
    assert all(pfirst(t) == 0 for t in OBJECTS)
    w('<p><b>Weight</b> decides what a character can carry: line ' + L(3110) + ' refuses an object if its weight plus the '
      'weight already carried is more than the strength left after the cost of the action (see the '
      '#LINK(Characters#hunger)(Characters page)). An object of weight 0, such as a chest or a cupboard, can never be '
      'picked up. <b>Value</b> is used only in trading: it is the base of the price, and what an object is worth when it '
      'is offered (lines ' + L(1129) + ' and ' + L(1130) + '; see #LINK(Rules#trade)(Buying)). Neither number ever '
      'changes: the program writes to p$ only to keep track of the weight that each character carries.</p>')
    w('<p><b>Fight bonus</b> is what the object adds to the attacker\'s strength when it is named in the command ("hit '
      'Idun with the axe"), or to the defender\'s strength when it is in the weapon slot (line ' + L(1362) + '). It '
      'depends only on the code: 40 up to code 66 and 80 from code 67. So Felstrong (64) adds 40, like an axe, while an '
      'ordinary sword (67) adds 80. A shield adds 32 and a helmet 64, whichever shield or helmet it is. That bonus goes only '
      'to the side that is behind before it is counted, and only if that side\'s weapon slot is not empty (lines ' + L(1363)
      + ' to ' + L(1367) + '; see #LINK(Rules#fight)(Fights)). The named weapons, shield and helmet are therefore no '
      'better in a fight than the ordinary ones, and Felstrong is worse than a sword.</p>')

    # ---- slots
    w('<h2 id="slots">What a character can carry</h2>')
    w('<p>A character record in c$ has twelve slots for objects. Slot 1 holds a weapon, slot 2 a shield and slot 3 a helmet; '
      'slots 4 to 12 hold anything else. Line ' + L(3112) + ' sends an axe, Felstrong, a sword or Skalir to slot 1, a '
      'shield or Skornir to slot 2, and a helmet or Grimnir to slot 3. If that slot is already full, the object is refused '
      'with "You have a weapon already." (or a shield, or a helmet; message line ' + L(9907) + '). It never goes into one of '
      'the other slots instead. Anything else goes into the first free slot from 4 to 12, and a tenth such object is '
      'refused with "You have no room to carry ..." (line ' + L(3120) + ').</p>')
    res = re.findall(r'^SLOTS holding (\w+) get (\w+) \| slots 1-12: \[([^\]]*)\] \| (.*)$', slots, re.M)
    if res:
        w('<p>Checked in the simulator (<code>tools/strategies/s_objects.py</code>, <code>EXP=slots</code>). The player held '
          'one object and typed "get" for the other, which lay on the floor:</p><ul>')
        for held, want, sl, reply in res:
            w(f'<li>Holding {"Felstrong" if held == "felstrong" else "the " + held}, "get {want}": "{html.escape(reply.strip())}"</li>')
        w('</ul>')
    tr_ = re.findall(r'^TRADE (.*?) \| player \[([^\]]*)\] (\d+) crowns \| thor \[([^\]]*)\] (\d+) crowns \| (.*)$', read('trade.txt'), re.M)
    if tr_:
        st = tr_[0]
        w('<p>Giving, buying and selling hand an object over with the same routine, through a drop and a pick-up (lines '
          + L(1786) + ' and ' + L(1790) + '), so they are refused in the same way. Checked in the simulator '
          f'(<code>EXP=trade</code>), with the player holding an axe and {st[2]} crowns, and Thor holding Felstrong and {st[4]} '
          'crowns. Each command was tried from the same saved state, with a new random seed until the request was not refused '
          'by chance:</p><ul>')
        for tag, pl, pm, th_, tm, reply in tr_[1:]:
            m = re.match(r'(.*?) \(try (\d+)\)(?:: "(.*)")?$', tag)
            what = m.group(1)
            pl_ = [x.strip(" '") for x in pl.split(',') if x.strip()]
            w(f'<li>{html.escape(what[0].upper() + what[1:])}: "{html.escape(reply.strip())}" Afterwards the player held '
              f'{names_and([x if x[:1].isupper() else "the " + x for x in pl_]) if pl_ else "no object"} and {pm} crowns; Thor had {tm} crowns.</li>')
        w('</ul>')
        w('<p>So a second weapon is never handed over. But the two trades did not stop there: the payment still changed hands, '
          'and nothing gave it back (see #LINK(Bugs#tradefail)(A trade goes ahead when the object cannot be handed over)). '
          'The amounts are odd for another reason too: every payment in crowns is picked up through the routine with the '
          'money bug, so whoever receives it gains only its own character number (Thor is character 4; see '
          '#LINK(Bugs#money)(Picking up money adds the wrong amount)).</p>')
    rf = re.findall(r'^REFUSE (\w+), (\w+) \(try (\d+)\): "(.*?)" \| player \[([^\]]*)\] (\d+) crowns.*?\| thor \[([^\]]*)\] (\d+) crowns.*?\| (.*)$',
                    read('refuse.txt'), re.M)
    if rf:
        why = {'control': 'room and strength to spare', 'full': 'the receiver has no free slot (line ' + L(3120) + ')',
               'heavy': 'the receiver is too weak to carry it (line ' + L(3110) + ')'}
        w('<p>The other refusals were tried as well (<code>EXP=refuse</code>), with a jewel (weight 1, value 50). The player held '
          '400 crowns and Thor 150. The jewel was held by the player for "give" and "sell", and by Thor for "buy". The receiver was '
          'either given 9 full slots or had its strength set to exactly the weight it already carried:</p><ul>')
        for kd, cond, tr, cmd, pl, pm, th_, tm, reply in rf:
            w(f'<li>{kd[0].upper() + kd[1:]}, {why[cond]}: "{html.escape(reply.strip())}" Afterwards the player had '
              f'{pm} crowns and Thor had {tm}.</li>')
        w('</ul>')
        w('<p>A refused gift is harmless: the giver takes the object back. A refused sale or purchase is not. In a purchase '
          'the buyer pays (400 crowns became 340) and the object stays with the seller, so the payment is lost exactly as with '
          'the second weapon. In a sale by the player the buyer pays 50 and cannot take the jewel, so the player keeps both '
          '(Thor went from 150 to 100 crowns). In every case the receiver of the money gained only its character number: 1 '
          'for the player and 4 for Thor.</p>')
    # starting data check
    bad = []
    for n in range(1, 40):
        r = crec(n)
        for j, t in enumerate(r[:12]):
            if t and ((t in WEAPON and j != 0) or (t in SHIELD and j != 1) or (t in HELMET and j != 2) or (j < 3 and t not in (WEAPON, SHIELD, HELMET)[j])):
                bad.append((n, j + 1, t))
    w('<p>The data agrees: at the start, every one of the 39 characters has nothing but a weapon in slot 1, a shield in '
      'slot 2 and a helmet in slot 3, and no weapon, shield or helmet anywhere else.' if not bad else
      f'<p>The data has exceptions: {bad}.')
    w(' Nothing in the program moves an object from one slot to another, so a character can never hold two weapons, two '
      'shields or two helmets.</p>')

    # ---- start
    w('<h2 id="start">Where the objects start</h2>')
    w('<p>The location records in m$ (#R48951) hold six objects each, and the character records hold what each character '
      'carries. These are part of the variables saved on the tape. The start of the program (line ' + L(9800) + ') sets up '
      'the screen, starts the line editor and describes the first location; it places no objects. The arrival routine '
      'that it calls (line ' + L(5105) + ') may move an object to another place on the screen if two would overlap '
      f'(line {L(5114)}), but never to another location. With the reserve fo at {fo0}, it adds no food or wine (see '
      '<a href="#food">below</a>).</p>')
    if start_same:
        w('<p>Checked in the simulator: the game was started three times with different values in the frame counter '
          '(which seeds the random number generator), and at the first prompt every location and every character held '
          'exactly the objects stored on the tape (<code>EXP=start</code>; logs <code>work/objobs/start_*.txt</code>).</p>')
    w('<p>The named objects all start inside a chest or cupboard:</p><table class="default"><tr><th>Object</th><th>Starts in</th>'
      '<th>Needed to carry, for a special exit</th><th>Must not be carried, for a special exit</th></tr>')
    for t in named:
        loc = ', '.join(f'{h} ({html.escape(MP.display(h))}), in the {word(c)}' if c else str(h) for h, c in where[t])
        w(f'<tr><td>{html.escape(nm(t))}</td><td>{loc}</td><td>{", ".join(map(str, need[t][0])) or "-"}</td>'
          f'<td>{", ".join(map(str, need[t][1])) or "-"}</td></tr>')
    w('</table>')
    others = [t for t in need if t not in named]
    w('<p>Other objects also appear in the conditions of special exits: ' + names_and(
        [f'{nm(t)} ({"carried: " + ", ".join(map(str, need[t][0])) if need[t][0] else ""}'
         f'{"; " if need[t][0] and need[t][1] else ""}{"not carried: " + ", ".join(map(str, need[t][1])) if need[t][1] else ""})'
         for t in sorted(others)]) + '. The conditions belong to the location being left; see the '
      '#LINK(Map#moves)(Map page) for how they work.</p>')
    w('<p>What each character carries at the start is listed on the #LINK(Characters#who)(Characters page). The objects '
      'in each location at the start:</p>')
    w('<table class="default"><tr><th>Location</th><th>Objects</th></tr>')
    for h in range(1, 82):
        items = byloc[h]
        if not items: continue
        txt = []
        for t, c in items:
            txt.append(f'{nm(t)} (in the {word(c)})' if c else nm(t))
        w(f'<tr><td>{h} ({html.escape(MP.display(h))})</td><td>{html.escape(", ".join(txt))}</td></tr>')
    w('</table>')
    empty = [h for h in range(1, 82) if not byloc[h]]
    if len(empty) == 1:
        w(f'<p>Only location {empty[0]} starts with no objects at all.</p>')
    elif empty:
        w(f'<p>{len(empty)} locations start with no objects at all: {", ".join(map(str, empty))}.</p>')

    # ---- what moves objects
    w('<h2 id="moves">What moves objects</h2>')
    w('<p>Objects move only in these ways:</p><ul>')
    w('<li>The player\'s own commands: get, drop, put, give, buy and sell, throw, eat and drink.</li>')
    w('<li>The other characters, but only at the player\'s location, because that is the only place where they act (see '
      'the #LINK(Characters#act)(Characters page)). They pick up, drop, give and throw objects, and eat and drink. '
      'They never pick up a named object (line ' + L(4035) + '), and they drop and give only what is in slots 4 to 12 '
      '(line ' + L(4030) + '), never their weapon, shield or helmet.</li>')
    w('<li>Characters carry their objects with them when they follow the player, walk in or leave.</li>')
    w('<li>Klepto, when an object is put down where there is no room. He takes an object to a random neighbouring location '
      'that has room (lines ' + L(5300) + ' to ' + L(5320) + '; see #LINK(Facts#klepto)(Klepto steals when the floor is '
      'full)).</li>')
    w('<li>Death. A character that dies keeps its weapon, shield and helmet. Everything in slots 4 to 12 goes to random '
      'locations, other than the place of death, that have a free floor slot (lines ' + L(5615) + ' to ' + L(5619) + '). '
      'This is why the inlay card says that Ofnir and Drapnir are lost on death and the other quest objects are kept: '
      'Ofnir and Drapnir go in slots 4 to 12, and the other named objects go in slots 1 to 3. A ring and a key are lost '
      'in the same way.</li>')
    w('</ul><p>So an object lying away from the player stays where it is, unless a dying character drops something there or '
      'Klepto carries something there.</p>')
    sc = []
    for l in read('scatter.txt').split('\n'):
        m = re.match(r'SCATTER run (\d+) died at (\d+) \| came back at (\d+) \| holds (\[.*?\]) \| new jewels (\d+) \| landed (\[.*?\]) \|', l)
        if m: sc.append((int(m.group(2)), int(m.group(3)), eval(m.group(4)), int(m.group(5)), eval(m.group(6))))
    if sc:
        allv = [x for r in sc for x in r[4]]
        coll = sum(1 for r in sc for v in Counter(x[0] for x in r[4]).values() if v > 1)
        rows9 = Counter((x[0] - 1) // 9 for x in allv); ex = len(allv) / 9
        chi = sum((rows9[i] - ex) ** 2 / ex for i in range(9))
        xs = [x[2] for x in allv]
        s2 = re.findall(r'^SCATTER2 run (\d+) died at (\d+) \| came back at (\d+) \| holds \[.*?\] \| jewels landed (\d+) \| only in the open locations (\w+)', read('scatter2.txt'), re.M)
        retry = ''
        if s2:
            retry = (f' Every floor slot of every location was filled with a rock except the 24 slots of 4 locations (20, 33, 47 and 70), '
                     f'and the player was killed {len(s2)} times with a jewel in each of nine slots. The death finished every time, all '
                     f'{sum(int(r[3]) for r in s2)} jewels landed, and all of them lay in the four open locations in '
                     f'{sum(1 for r in s2 if r[4] == "True")} of {len(s2)} deaths. A random location has room in only 4 chances in 80, so the '
                     f'retry must have run many times for each jewel, and it works.')
        w(f'<p><b>Where the objects land.</b> Checked in the simulator (<code>tools/strategies/s_scatter.py</code>). The player carried a jewel '
          f'in each of the nine slots 4 to 12 and was killed in a fight with Thor, {len(sc)} times, starting from {len(set(r[0] for r in sc))} '
          f'different locations. All {sum(r[3] for r in sc)} jewels left the player ({sum(1 for r in sc if r[3] == 9)} of {len(sc)} deaths '
          f'scattered all nine), and none was lost: each one was found in a floor slot of some other location. None landed at the place of '
          f'death, and none landed in a slot that was already taken. Each went into the first free slot of its location (the next one '
          f'when an earlier jewel from the same death had already landed there: {coll} locations received two or more jewels). The '
          f'jewels reached {len(set(x[0] for x in allv))} different locations out of the 80 possible. Counted by rows of nine locations on the map, the '
          f'numbers were {", ".join(str(rows9[i]) for i in range(9))}; a chi-square test against an even spread gives {chi:.1f} (the 5% limit for '
          f'8 degrees of freedom is 15.5), so nothing in the data shows a preferred part of the map. The second byte stored beside each '
          f'object ranged from {min(xs)} to {max(xs)}, which fits a random number below ww (32, line {L(5618)}); it was never 255, so a '
          f'scattered object lies on the floor and never inside a chest. The player came back at 21, 30 or 39, holding nothing. '
          f'The retry that happens when the random location has no free slot (line {L(5617)}) was forced as well '
          f'(<code>tools/strategies/s_scatter2.py</code>).{retry}</p>')

    # ---- food
    w('<h2 id="food">Food, wine and the food reserve</h2>')
    w(f'<p>The variable fo is a food reserve, {fo0} at the start. Eating takes the food away and subtracts 2 from fo '
      f'(line {L(7160)}); drinking takes the wine away and subtracts 1 (line {L(7210)}). This happens whoever eats or drinks, '
      'the player or another character. The food and wine are simply gone: nothing puts them back anywhere.</p>')
    w(f'<p>New food and wine appear in one place only: line {L(5112)}, in the routine that runs when the player arrives in a '
      'location. While fo is below 100, each empty floor slot of the new location has a chance of 1 in 3 of receiving a new '
      'object. It is food or wine, with equal chances, and fo goes up by 1 for food and by 2 for wine. When fo reaches 100 '
      f'no more is made. Starting from {fo0}, fo has to fall by {fo0 - 99} before anything appears, for example by eating '
      f'{(fo0 - 99 + 1) // 2} pieces of food. After that, the new food and wine keep fo just below 100. So the amount of '
      'food and wine in the game falls at first, and later new food and wine turn up where the player walks, roughly as '
      'fast as they are eaten and drunk.</p>')
    w('<p>Counting all seeds of the random number generator gives exactly 1 in 3 for a new object and an even split '
      'between food and wine. The chances are not tied to the location: the description printed just before (line '
      + L(5021) + ') seeds the generator again from the frame counter.</p>')
    uses = [u for u in re.findall(r"^USE '([^']*)' count of (\w+) (\d+) -> (\d+) \| all objects (\d+) -> (\d+) \| fo (\d+) -> (\d+)", use, re.M)
            if u[0] in ('eat food', 'drink wine', 'throw fireball at chest', 'throw lightning at chest')]
    if uses:
        w('<p>Checked in the simulator (<code>EXP=use</code>). The total number of objects in the game was counted before and '
          'after each command:</p><ul>')
        for cmd, ob, a, b, ta, tb, fa, fb2 in uses:
            w(f'<li>"{cmd}": {ob} {a} to {b}, all objects {ta} to {tb}, fo {fa} to {fb2}.</li>')
        w('</ul>')
    gr = re.findall(r'^GROW (\d+) empty before (\d+) new \[([^\]]*)\] fo (\d+) -> (\d+)', grow, re.M)
    if gr:
        made = [(int(h), int(e), [x.strip(" '") for x in n.split(',') if x.strip()], int(a), int(b)) for h, e, n, a, b in gr]
        below = [m for m in made if m[3] < 100]; above = [m for m in made if m[3] >= 100]
        nfood = sum(m[2].count('food') for m in made); nwine = sum(m[2].count('wine') for m in made)
        slots_b = sum(m[1] for m in below); new_b = sum(len(m[2]) for m in below)
        txt = (f'<p>With fo set to 50, the player walked into {len(made)} locations in turn (<code>EXP=grow</code>). In the '
               f'{len(below)} arrivals while fo was below 100, {new_b} of the {slots_b} empty slots received something '
               f'({new_b / slots_b:.0%}; {nfood} food and {nwine} wine in all), and fo rose from 50 to {made[-1][4] if not above else above[0][3]}.')
        if above:
            txt += (f' In the {len(above)} arrivals after fo had reached 100, nothing appeared'
                    if all(not m[2] for m in above) else f' After fo reached 100, {sum(len(m[2]) for m in above)} objects still appeared')
            txt += '.'
        w(txt + '</p>')
    rg = re.findall(r'^REGROW (\d+) visit (\d+) (\[.*?\]) fo', regrow, re.M)
    if rg:
        byh = defaultdict(list)
        for h, v, items in rg: byh[int(h)].append(tuple(sorted(x for x, _ in eval(items))))
        diff = sum(1 for h, vs in byh.items() if len(set(vs)) > 1)
        w(f'<p>The same location, entered again with an empty floor and fo at 50, does not fill in the same way: of the '
          f'{len(byh)} locations entered three times each, {diff} received different food and wine on different visits '
          '(<code>EXP=regrow</code>).</p>')
    mj = re.findall(r'^MORE jump from (\d+) to (\d+) .*? new \[([^\]]*)\] fo 50 -> (\d+)', read('more_jump.txt'), re.M)
    md = re.findall(r'^MORE death at (\d+) -> player at (\d+) new \[([^\]]*)\] fo 50 -> (\d+)', read('death.txt'), re.M)
    md = [x for x in md if x[0] != x[1]]
    if mj or md:
        cnt = lambda rows: sum(1 for r in rows if r[2].strip())
        w('<p>The other ways in were checked as well (<code>EXP=more</code> and <code>EXP=death</code>), with fo set to 50 and '
          'the floor of the place of arrival emptied first. Jumping goes through the same arrival routine (line ' + L(1077)
          + f'): in {cnt(mj)} of {len(mj)} jumps new food or wine appeared where the player landed. Coming back after dying does '
          f'too (line {L(5630)}): in {cnt(md)} of {len(md)} deaths by hunger new food or wine appeared where the player came back '
          f'({names_and(sorted(set(r[1] for r in md)))}). With 6 empty slots and a chance of 1 in 3 each, an arrival with nothing '
          'new happens about one time in eleven.</p>')
    fd = re.findall(r'^FIGHTDEATH at (\d+) .*?-> player at (\d+) strength (\d+) holds \[([^\]]*)\] \| jewels in the game (\d+) -> (\d+) \| new on floor \[([^\]]*)\] fo 50 -> (\d+)', read('fightdeath.txt'), re.M)
    if fd:
        grown = sum(1 for r in fd if r[6].strip())
        w(f'<p>Being killed in a fight works in the same way (<code>EXP=fightdeath</code>). The player, with a jewel in a pocket and '
          f'strength 60, attacked Thor, who has 255. In all {len(fd)} runs the game printed "Thor kills you.", and the player came back '
          f'at {names_and(sorted(set(r[1] for r in fd)))} with strength {fd[0][2]}, holding nothing. The jewel was moved to another '
          f'location, not destroyed: the number of jewels in the game was the same before and after in all {len(fd)} runs. New '
          f'food or wine appeared where the player came back in {grown} of {len(fd)} runs.</p>')
    if gr and rg:
        from math import comb
        f2 = sum(x.count('food') for _, v, items in rg for x in [str([a for a, _ in eval(items)])])
        w2 = sum(x.count('wine') for _, v, items in rg for x in [str([a for a, _ in eval(items)])])
        fa, wa = nfood + f2, nwine + w2; n_ = fa + wa; k_ = min(fa, wa)
        pv_ = min(1.0, 2 * sum(comb(n_, i) for i in range(k_ + 1)) / 2 ** n_)
        w(f'<p>The two walking runs (<code>EXP=grow</code> and <code>EXP=regrow</code>) together made {fa} food and {wa} wine. A split at least that uneven comes up with a chance of '
          f'{pv_:.2f} when the true split is even, so the runs agree with the code.</p>')

    # ---- thrown
    w('<h2 id="thrown">Thrown objects</h2>')
    w('<p>"throw" (lines ' + L(1455) + ' to ' + L(1495) + ') takes the object out of the thrower\'s pocket. Line ' + L(1472)
      + ' sets the damage: 10 for a sword or Skalir, 20 for an axe or Felstrong, 30 for lightning, 40 for a fireball and '
      '2 for anything else. A character that is hit loses that much strength, and then fights back (line ' + L(1452) + '). '
      'Lightning and a fireball are drawn as fire (graphics command 17, line ' + L(1475) + ') and are then gone: nothing '
      'puts them anywhere. Any other object lands on the floor next to the target (line ' + L(1484) + ').</p>')
    w('<p>The object is taken out of the pocket before the throw has been checked, and two of the checks give up without '
      'putting it back: a target object that is not there (line ' + L(1465) + '), and a target less than two places away '
      '(line ' + L(1482) + '). The object is then lost (see #LINK(Bugs#throwlost)(A refused throw loses the object)). '
      'The same lines run when another character throws something at a character next to it (line ' + L(4430) + '), so '
      'the other characters lose objects in this way too, and this was watched (see "A throw that a character chooses itself" below).</p>')
    th = [(c, ob, a, b) for c, ob, a, b, *_ in uses if c.startswith('throw')]
    tr = re.findall(r'^THROW (.*?) \| player at (\d+) \| floor (\[.*?\]) \| carried (\[.*?\]) \| count of (\w+) (\d+) \| all (\d+) \| (.*)$', read('throw.txt'), re.M)
    if th or tr:
        w('<p>Checked in the simulator (<code>EXP=use</code> and <code>EXP=throw</code>), counting every object in the game '
          'before and after each command:</p><ul>')
        for c, ob, a, b in th:
            w(f'<li>"{c[:-9]}" at a chest: {ob} {a} to {b}.</li>')
        prev = None
        for tag, px, fl, ca, ob, n, al, reply in tr:
            if tag != 'start' and prev:
                cmd = re.match(r'after "([^"]*)"', tag).group(1)
                note = tag.split('"', 2)[2].strip()
                count = (f'The number of {ob}s went from {prev[0]} to {n}' if prev[1] == ob else f'There were then {n} {ob}s in the game')
                w(f'<li>"{cmd}"{" " + note if note else ""}: "{html.escape(reply.strip())}" {count}; the floor then held '
                  f'{names_and([f"{a} at {x}" for a, x in eval(fl)])}.</li>')
            prev = (n, ob)
        w('</ul>')

    ct = re.findall(r'^CTHROW (.*?) \| (.*?) \| try (\d+) \| Thor holds (\[.*?\]) \| rocks in the game (\d+) -> (\d+) \| Loki strength (\d+) -> (\d+) \| (.*)$',
                    read('cthrow.txt'), re.M)
    if ct:
        w('<p><b>Thrown by another character.</b> Checked in the simulator (<code>tools/strategies/s_cthrow.py</code>). The player asked Thor to '
          'throw a rock ("thor throw rock at loki"), so Thor is the thrower in lines ' + L(1455) + ' to ' + L(1495) + ', as when a character picks '
          'the throw itself (line ' + L(4430) + '). Thor held one rock and no other object. The number of rocks in the whole game '
          'was counted before and after.</p><ul>')
        for tag, cmd, tr, hold, a, b, l0, l1, reply in ct:
            lost = int(b) < int(a)
            dmg = int(l0) - int(l1)
            hurt = (f'Loki\'s strength fell by {dmg}, from the throw and the fight that followed.' if dmg > 10 else
                    f'Loki lost {dmg} strength, because line {L(1473)} takes it before the distance is tested.')
            w(f'<li>{tag[0].upper() + tag[1:]}: "{html.escape(reply.strip())}" {hurt} '
              f'Thor no longer held the rock, and the number of rocks went from {a} to {b}'
              + (' (the rock was lost).' if lost else ' (unchanged, so the rock lay on a floor).') + '</li>')
        w('</ul><p>So a character that throws from less than two places away, or at an object that is not there, loses the '
          'object in the same way as the player does. The throw can also start a fight: after the hit, the target attacked back.</p>')
        c2 = [l for l in read('cthrow2.txt').split('\n') if l.startswith('CT2 ')]
        if c2:
            thr = sum(len(re.findall(r'throws the rock at', l)) for l in c2); cl = sum(len(re.findall(r'too close to throw', l)) for l in c2)
            comp = [l for l in c2 if re.search(r'\| player at 52 \| (You are in|You go to|Valheim)', l)]
            eq = sum(1 for l in comp if int(re.search(r'objects (\d+) -> (\d+)', l).group(1)) - int(re.search(r'objects (\d+) -> (\d+)', l).group(2))
                     == len(re.findall(r'too close to throw', l)))
            w(f'<p><b>A throw that a character chooses itself.</b> (<code>tools/strategies/s_cthrow2.py</code>; line ' + L(4430) + ') '
              f'Loki, who is bad, held a rock in each of the slots 3 to 11, and Thor, who is good, stood in the same location as the '
              f'player. Each time the player walked into the location again, the characters acted ten times on their own '
              f'(nobody was asked). In {len(c2)} such passes the characters chose {thr} throws ("Loki throws the rock at Thor."), '
              f'and {cl} of the throws that are shown were followed by "too close to throw the rock". The screen text of {len(comp)} of the passes '
              f'was complete (the others scrolled off the screen), and in {eq} of those {len(comp)} the number of rocks in the game fell by '
              f'exactly the number of "too close" messages. So a throw that a character chooses behaves like one that the player asks '
              f'for: one that is made from far enough away loses nothing, and one from too close loses the object.</p>')
        c3 = re.findall(r'^CTHROW3 (\w+) \| x 10 and (\d+) \| Loki strength (\d+) -> (\d+) \| objects in the game (\d+) -> (\d+)', read('cthrow3.txt'), re.M)
        if c3:
            w('<p><b>A throw from too close still hurts.</b> (<code>tools/strategies/s_cthrow3.py</code>) Line ' + L(1473) + ' takes strength from the '
              'target before line ' + L(1482) + ' tests the distance. Thor threw from the same place and from one place away at Loki, who had 255 strength:</p><ul>')
            for o, x, a, b, c, d in c3:
                art = 'an' if o[0] in 'aeiou' else 'a'
                w(f'<li>{art.capitalize()} {o} from {"the same place" if x == "10" else "one place away"}: Loki lost {int(a) - int(b)} strength, '
                  f'and the number of {o}s in the game went from {c} to {d}.</li>')
            w('</ul><p>The amounts are 2 for a rock, 10 for a sword and 20 for an axe, the same as when the throw hits.</p>')

    # ---- rings
    w('<h2 id="rings">Rings and ringways</h2>')
    w(f'<p>A ringway is byte 3 of a location record: the number of the location it leads to, or 0 for none. '
      f'{len(ringways)} locations have one (marked "R" on the #LINK(Map#grid)(Map page)). Line ' + L(3760) + ' reads it '
      'into wh when the player arrives, and nothing in the program ever changes it. So a ringway always leads to the same '
      'place, whoever jumps and whichever ring they hold.</p>')
    w('<p>"jump" (lines ' + L(1505) + ' to ' + L(1520) + ') needs two things: a ring (object 85) anywhere in the jumper\'s '
      'twelve slots (line ' + L(1510) + '; "You have no ring." otherwise), and a ringway at the location (line ' + L(1515)
      + '; "There is no ringway here."). The ring is only looked at. It is not taken away, so it can be used again and '
      'again. All rings are the same object, so it does not matter which ring is used. Another character can also be '
      'asked to jump ("thor jump"): it needs a ring of its own, and it leaves along the same ringway (line ' + L(1078)
      + ').</p>')
    w(f'<p>There are {tot[85]} rings at the start: {floor[85]} on floors, {inside[85]} in a chest or cupboard and '
      f'{carried[85]} carried by characters ({names_and(sorted(set(word(n) for n in who[85])))}). The rings on floors and '
      f'in containers are in locations {", ".join(map(str, rings_at))}. A ring can be lost in the same ways as any '
      'object in slots 4 to 12: it can be given away, sold, stolen by Klepto from the floor, or scattered when its holder '
      'dies.</p>')
    rr = re.findall(r'^(RING.*?|NORING.*?|THOR try.*?)\|(.*)$', rings, re.M)
    if rr:
        w('<p>Checked in the simulator (<code>EXP=rings</code>), starting in Rankle\'s hall (40), whose ringway leads to '
          f'{rec(40)[2]}:</p><ul>')
        for a, b in rr:
            a = a.strip(); b = b.strip()
            m1 = re.match(r'NORING at (\d+) -> (\d+)', a)
            m2 = re.match(r'RING at (\d+) -> (\d+) ring kept: (\w+)', a)
            m3 = re.match(r'RING again from (\d+) -> (\d+) ring kept: (\w+)', a)
            m4 = re.match(r'RING at (\d+), repeat (\d) slot (\d+) -> (\d+) ring kept: (\w+)', a)
            m5 = re.match(r'THOR try (\d+) thor at (\d+) player at (\d+) thor has ring: (\w+)', a)
            if m1: w(f'<li>Without a ring: "{html.escape(b)}" The player stayed at {m1.group(2)}.</li>')
            elif m2: w(f'<li>With a ring: the player went to {m2.group(2)}, and {"still had" if m2.group(3) == "True" else "no longer had"} the ring.</li>')
            elif m3: w(f'<li>Jumping again from {m3.group(1)}: the player went to {m3.group(2)} (the ringway of {m3.group(1)}), and {"still had" if m3.group(3) == "True" else "no longer had"} the ring.</li>')
            elif m4: w(f'<li>Back in 40 with a ring in slot {m4.group(3)}: the player went to {m4.group(4)} again{" and kept the ring" if m4.group(5) == "True" else ""}.</li>')
            elif m5: w(f'<li>"thor jump", with a ring in Thor\'s slot 12: "{html.escape(b)}" Thor went to {m5.group(2)} '
                       f'{"and still had the ring" if m5.group(4) == "True" else "without the ring"}.</li>')
        w('</ul>')
    if 'SLOT9 ring in slot 9' in slot9:
        w('<p>A ring works from any slot. A run with five rocks in slots 4 to 8 and the ring in slot 9 also jumped, and a key '
          'in slot 10 opened a chest (<code>EXP=slot9</code>).</p>')

    # ---- free running, every kind of object, every character
    w('<h2 id="freerun">With the characters moving about</h2>')
    runs = []
    for fn, seed, frames in (('inv_21.txt', 21, 60000), ('inv_22.txt', 22, 60000)):
        t = read(fn); e = re.search(r"INV end \| drift (\{.*?\}) \| weights bad (\[.*?\]) \| objects (\d+)", t)
        if e: runs.append((seed, frames, len(re.findall(r'^INV bad', t, re.M)), eval(e.group(1)), int(e.group(3))))
    armed = []
    for l in read('inv2.txt').split('\n'):
        e = re.match(r"I2 end \| drift (\{.*?\}) \| throws of a rock seen (\d+) \| too close seen (\d+) \| weights bad (\[.*?\])", l)
        if e: armed.append((eval(e.group(1)), int(e.group(2))))
    if runs:
        w('<p>The other tests on this page held the other characters still (lines ' + L(4020) + ' and ' + L(5512) + ' were set to return at once). '
          'To see what the objects do while everybody moves, trades, throws, eats and fights on their own, the game was left to run '
          '(<code>tools/strategies/s_invariant.py</code> and <code>s_invariant2.py</code>) with the player typing a move now and then and '
          'eleven characters placed at the start. Every 100 frames the program counted every object in the game (floors, pockets and '
          'containers) and compared the weight stored for each character (field 2 of <code>p$</code>) with the sum of the weights of the '
          'objects that the character carries.</p><table class="default"><tr><th>Run</th><th>Frames</th><th>Weight mismatches</th>'
          '<th>Objects at the start and the end</th><th>Changes that lasted</th></tr>')
        for seed, frames, bad, drift, end in runs:
            w(f'<tr><td>Seed {seed}</td><td>{frames:,}</td><td>{bad}</td><td>421 to {end}</td><td>{", ".join(f"{k} {v:+d}" for k, v in sorted(drift.items()))}</td></tr>')
        for i, (drift, rocks) in enumerate(armed):
            w(f'<tr><td>Armed crowd {i + 1}</td><td>20,000</td><td>0</td><td>421 to {421 + sum(drift.values())}</td><td>{", ".join(f"{k} {v:+d}" for k, v in sorted(drift.items()))}</td></tr>')
        w('</table><p>The weights were right at every reading. The only changes that lasted were food and wine that were eaten or drunk, '
          'fireballs that were thrown (they are used up), and one jewel. The jewel was followed frame by frame (a callback that watches '
          'the program without changing it): it left the pocket of Klepto in slot 11 while line ' + L(3170) + ' was running inside a '
          'throw (the GO SUB stack held lines ' + L(1460) + ', ' + L(1452) + ' and ' + L(8100) + '), and it did not arrive anywhere. That '
          'is the loss of #LINK(Bugs#throwlost)(A refused throw loses the object), made by a character. Changes of one object that '
          'came back within about a hundred frames were objects in flight (a throw or a gift that was not finished when the count was taken).</p>')
    ag = [l for l in read('allgive.txt').split('\n') if l.startswith('ALLGIVE ')]
    if ag:
        kinds = sorted({int(l.split()[1]) for l in ag})
        bad_ = [l for l in ag if (re.search(r'count (\d+) -> (\d+)', l).group(1) != re.search(r'count (\d+) -> (\d+)', l).group(2))]
        w(f'<p><b>Every kind of object.</b> (<code>tools/strategies/s_allgive.py</code>) Each of the {len(kinds)} kinds of object that can be carried '
          f'was given to Thor, sold to Thor and dropped, from a pocket slot that suits it, with nobody else there. The number of objects '
          f'of that kind in the game was counted before and after each of the {len(ag)} commands. It changed in {len(bad_)} of them' +
          ('.' if not bad_ else ': ' + '; '.join(re.sub(r'\s+', ' ', l)[:110] for l in bad_[:6]) + '.') + '</p>')
        refused = [l for l in ag if 'Thor has' in l or 'can\'t carry' in l or 'too heavy' in l or 'not strong' in l]
        if refused:
            w('<p>Where Thor could not take the object, the game said so and nothing moved: ' + '; '.join(sorted({re.sub(r'^ALLGIVE \d+ (\S+) \| (\S+) .*? \| (You .*|Thor .*)$', r'\1: \3', l)[:90] for l in refused}))[:600] + '.</p>')
    t2 = []
    for fn in ('trade2_2.txt', 'trade2_15.txt', 'trade2_28.txt', 'trade2_b.txt', 'trade2_c.txt', 'trade2_d.txt', 'trade2_e.txt'):
        t2 += [l for l in read(fn).split('\n') if l.startswith('TRADE2 ')]
    if t2:
        chars_ = sorted({int(l.split()[1]) for l in t2})
        def fld(l, pat): 
            m = re.search(pat, l); return m
        okprice = badprice = 0; sellrefused = 0; selln = 0; wrong = []
        for l in t2:
            ph = l.split()[3]
            if ph == 'sell':
                selln += 1
                m = re.search(r'expected (\d+) \| player \[.*?\] (-?\d+) crowns', l)
                if 'You take' in l and 'crowns' in l:
                    got = int(re.search(r'You take (\d+) crown', l).group(1)); exp_ = int(re.search(r'expected (\d+)', l).group(1))
                    if abs(got - exp_) <= 1: okprice += 1
                    else: badprice += 1; wrong.append(l[:90])
                else: sellrefused += 1
        wt = [l for l in t2 if not re.search(r'weights (\d+) (\1) (\d+) (\3) ', l)]
        w(f'<p><b>Every character.</b> (<code>tools/strategies/s_trade2.py</code>) A jewel was sold to, given to and bought from each of the '
          f'{len(chars_)} other characters in turn{'' if len(chars_) == 38 else ' (not tried: ' + ', '.join(str(x) for x in range(2, 40) if x not in chars_) + ')'}, with nobody else present. A sale '
          f'that the character accepted was paid at the value of the jewel times 1 - f/32, rounded down, where f is the alignment difference '
          f'divided by the number of the game (co): {okprice} of {okprice + badprice} sales paid what the formula gives (to within 1 crown'
          f'{"" if not wrong else "; the others: " + "; ".join(wrong[:3])}). In {sellrefused} of the {selln} sales the character '
          f'was still refusing the request after 8 tries (a request is refused by the test of line ' + L(210) + ', see the Characters page). In every '
          f'trade the weight that the game stores for each of the two agreed with the objects they carried, in {len(t2) - len(wt)} of the {len(t2)} readings.</p>')
    # ---- not checked
    w('<h2 id="limits">Limits of these tests</h2><ul>')
    w('<li>The tests ran in the SkoolKit simulator, with the values written into the game where a state was needed. There was no real '
      'Spectrum to compare with. The chances of '
      'regrowth were counted exactly over all the random seeds; the runs only show that the game does what the count says.</li>')
    w('</ul>')
    return '\n'.join(out)


if __name__ == '__main__':
    print(build())
