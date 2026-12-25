#!/usr/bin/env python3
"""Junta lo escrito a mano (src/<modulo>.mano) con lo que se puede anotar solo, y lo deja en src/<modulo>.notes:

- LLAMADAS: cada `call` (y cada salto que se va de la rutina) lleva la primera frase de lo que hace la rutina.
- SALTOS: un salto condicional a un sitio con nombre lleva la frase de ese sitio.
- PARAMETROS: el `ld` del registro que se le pasa a una rutina conocida, en las seis instrucciones de antes.
- FICHAS: cada (ix+n) e (iy+n), con el nombre del campo. - RAM: cada direccion con nombre.
- TEXTOS: cada `ld` que apunta al numero de un texto lleva lo que dice, en español (tools/traducciones.tsv).
- MODISMOS: secuencias que se repiten igual y hacen siempre lo mismo.

Donde ya hay un comentario, no pone nada.

Uso:  anota.py            cuantos pondria en cada modulo
      anota.py --escribe  y los escribe
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402
import datos as D  # noqa: E402
import mano as M  # noqa: E402
import variables as V  # noqa: E402
import ver  # noqa: E402

ROM = B.rom()
V_TEXTOS = [("b3F", 0xA97A + 16, 0xA9E7), ("b3E", 0x974C, 0x974E), ("b2F", 0xB8C6, 0xB8CF), ("b3E", 0x8448, 0x8449), ("b2F", 0xB952, 0xB953), ("b2F", 0xB9D3, 0xB9E1), ("b02", 0x458A, 0x4591), ("b02", 0x436D, 0x436F), ("b02", 0x4447, 0x4448)]
DAT, MANO = {}, {}
INI = "# --- AUTO (tools/anota.py): no tocar a mano, se reescribe ---"
RE_IX = re.compile(r"\((i[xy])([+-])0?([0-9a-f]+)h\)")
RE_DIR = re.compile(r"\b0?([0-9a-f]{4})h\b")
RE_LDP = re.compile(r"^ld (a|b|c|d|e|h|l|hl|de|bc|ix),0?([0-9a-f]{1,4})h$")
RE_SALTO = re.compile(r"^(call|jp|jr|djnz)\s+(?:(n?z|n?c|p[oe]?|m),)?(\S+)$")
RE_COPIA = re.compile(r"^ld (a|b|c|d|e|h|l),(a|b|c|d|e|h|l)$")


def frase(t):
    return re.split(r"[:;(]", t)[0].strip().rstrip(".")[:90]


def nombres():
    """{(modulo, dir): (nombre, frase)} de todas las L."""
    out = {}
    for m in C.ORDEN:
        for ln in M.lee(m):
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                out[(m, int(p[1], 0))] = (p[2], frase(p[3] if len(p) > 3 else ""))
    por = {(m, n): f for (m, _), (n, f) in out.items()}
    for (m, a), (n, f) in list(out.items()):         # las tablas de `jp` del principio: lo que hace la rutina a la que saltan
        if not f:
            o, _n, org = C.MODULOS[m]
            if ROM[o + a - org] == 0xC3:
                dst = ROM[o + a - org + 1] | ROM[o + a - org + 2] << 8
                q = B.dueno(m, a, dst)
                f = out.get((q, dst), ("", ""))[1] if q else ""
                out[(m, a)] = (n, f)
    return out


def textos():
    """{direccion de un numero de texto: lo que dice}: los `ld hl,` que apuntan a un byte con el numero (c000:C8C2)."""
    out = {}
    with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
        es = {}
        for ln in f:
            if ln.startswith("en:"):
                q, _o, t, _e = ln.rstrip("\n").split("\t")
                es[int(q.split(":")[1], 16)] = re.sub(r"\|+", " / ", t.strip("|"))[:70]
    for m, d, h in V_TEXTOS:
        o, _n, org = C.MODULOS[m]
        for k in range(d, h):
            n = ROM[o + k - org]
            if n in es:
                out[k] = es[n]
    return out


def destino(m, a, t, por_nombre):
    """(modulo, direccion) de un operando de salto."""
    if t in por_nombre:
        return por_nombre[t]
    g = re.match(r"^(?:L_)?0?([0-9a-fA-F]{4})h?$", t) or re.match(r"^\$([+-]\d+)$", t)
    if not g:
        return None
    dst = a + int(g.group(1)) if t.startswith("$") else int(g.group(1), 16)
    if dst < 0x4000:
        return None, dst
    return B.dueno(m, a, dst), dst


def por_banco_lejano(m, nom):
    """{direccion del `ld`: frase} de las llamadas a otra pagina: el `ld hl,rutina` de c000:C039, y el `ld ix,` o `ld hl,` de
    las rutinas que las hacen por ellas (b02:4466, 4471, b2F:B511 y b3E:99D4)."""
    PUENTES = {("b02", 0x4466): 0x17, ("b02", 0x4471): 0, ("b2F", 0xB511): 0, ("b3E", 0x99D4): 0x17}
    out = {}
    lin = [x for x in ver.lineas(m) if x[0] is not None]
    por = {n: k for k, (n, _) in nom.items()}
    for i, (a, ins, _c) in enumerate(lin):
        g = re.match(r"^ld (hl|ix),0([0-9a-f]{4})h$", ins)
        if not g:
            continue
        v = int(g.group(2), 16)
        pag = None
        if i + 2 < len(lin) and lin[i + 1][1] == "exx" and re.match(r"^call (?:(?:r_)?lejos|0c0(?:39|00)h)", lin[i + 2][1]):
            h = re.match(r"^ld de,0([0-9a-f]{2})([0-9a-f]{2})h$", lin[i - 1][1])
            if h:
                pag = int(h.group(1 if v < 0x8000 else 2), 16)
        for k in range(i + 1, min(i + 3, len(lin))):
            h = re.match(r"^(?:call|jp) (\w+)$", lin[k][1])
            if h and pag is None:
                pag = PUENTES.get(por.get(h.group(1)))
        if pag is not None:
            dm = B.de_pagina(pag, v)
            n = nom.get((dm, v))
            if n:
                out[a] = "%s:%04X: %s" % (dm, v, n[1] or n[0])
    return out


def propuestas(m, nom, textos):
    por_nombre = {}
    for (mm, a), (n, _) in nom.items():
        por_nombre[n] = (mm, a)
    dirs = V.VARIABLES
    hechos = {int(ln.split()[1], 0) for ln in M.lee(m) if ln.startswith("C ")}
    lin = [x for x in ver.lineas(m) if x[0] is not None]
    out = {}

    def pon(a, t):
        if t and a not in hechos and a not in out:
            out[a] = t

    for a, t in por_banco_lejano(m, nom).items():
        pon(a, t)
    for i, (a, ins, _c) in enumerate(lin):
        ix = iy = None
        for mm, x, z, ix2, iy2 in V.RANGOS:
            if mm == m and x <= a < z:
                ix, iy = ix2, iy2
        g = RE_IX.search(ins)
        if g:
            n = int(g.group(3), 16) * (1 if g.group(2) == "+" else -1)
            pon(a, ((ix if g.group(1) == "ix" else iy) or {}).get(n))
        g = RE_SALTO.match(ins)
        if g:
            op, cond, t = g.groups()
            q = destino(m, a, t, por_nombre)
            if q:
                dm, dst = q
                fr = V.BIOS.get(dst) if dm is None else nom.get((dm, dst), ("", ""))[1]
                propio = dm == m
                if fr and (op == "call" or cond or not propio or op == "jp"):
                    pon(a, fr)
                n = nom.get((dm, dst), ("", ""))[0]
                pares = V.PARAMS_BIOS.get(dst, ()) if dm is None else V.PARAMS.get(n, ())
                if op in ("call", "jp"):
                    parametros(lin, i, pares, pon)
            continue
        g = re.match(r"^ld (?:hl|de|bc|ix|iy),0?([0-9a-f]{4})h$", ins)
        if g:
            v = int(g.group(1), 16)
            if v in textos and (m in ("b2F", "b02") or v >= 0xA000 or v in (0x974C, 0x974D, 0x8448)):
                pon(a, "«%s»" % textos[v])
        for g in RE_DIR.finditer(ins):
            v = int(g.group(1), 16)
            if v in dirs and v >= 0xC000 and not (ins.startswith("ld bc") and "(" not in ins):
                pon(a, dirs[v])
                break
    valores(m, lin, pon)
    sueltos(m, lin, pon)
    # modismos
    i = 0
    while i < len(lin):
        for pat in V.MODISMOS:
            if i + len(pat) <= len(lin) and all(re.fullmatch(rx, lin[i + k][1]) for k, (rx, _) in enumerate(pat)):
                for k, (_, com) in enumerate(pat):
                    if com:
                        pon(lin[i + k][0], com)
                i += len(pat) - 1
                break
        i += 1
    return out


def tablas_visibles(m):
    """{direccion: descripcion} de las tablas de datos que un modulo tiene a la vista con sus paginas de casa."""
    out = {}
    pags = {"b00": (0, 0x1F), "b01": (0, 0x1F), "b3E": (0, 0x1F), "c000": (1, 0x1F), "b02": (1, 2), "b2E": (0, 0x17), "b2F": (0, 0x17)}.get(m, ())
    for p in pags:
        for q in (2 * p, 2 * p + 1):
            mm = C.nombre(q)
            for ln in M.lee(mm) + DAT.get(mm, []):
                g = ln.split(None, 4)
                if g[0] == "D" and len(g) > 4 and g[3] not in ("libre", "codigo_de_ram"):
                    out[int(g[1], 0)] = frase(g[4])
    return out


def valores(m, lin, pon):
    """Que se compara y con que: sigue de que variable salio A (o el registro de V.REGISTROS) hasta la comparacion y su salto; las
    constantes que van a una variable; las tablas que se leen; y los desplazamientos dentro de una ficha."""
    tab = tablas_visibles(m)
    var = dato = pregunta = None
    base = None
    for i, (a, ins, _c) in enumerate(lin):
        sig = lin[i + 1][1] if i + 1 < len(lin) else ""
        g = re.match(r"^ld a,\(0([0-9a-f]{4})h\)$", ins)
        if g:
            var, dato, pregunta = int(g.group(1), 16), None, None
            continue
        g = re.match(r"^ld a,([bcdehl])$", ins)
        if g:
            var = dato = pregunta = None
            for mm, x, z, r, v in V.REGISTROS:
                if mm == m and x <= a < z and r == g.group(1):
                    var = v
            continue
        g = re.match(r"^ld (hl|de|bc),0?([0-9a-f]{4})h$", ins)
        if g:
            v = int(g.group(2), 16)
            if v in V.ALIAS and v >= 0x9000:
                pon(a, V.ALIAS[v])
                dato = V.ALIAS[v]
            elif v >= 0x4000 and v in tab:
                pon(a, tab[v])
                dato = tab[v]
            elif base and base[0] == i - 1 and v:
                n, campos_, que = V.FICHAS[base[1]]
                pon(a, "%s 0x%02X: %s" % (que, v // n, campos_.get(v % n, "").strip()))
            if g.group(1) == "hl":
                base = None
            continue
        g = re.match(r"^ld (?:hl|ix|iy),\(0([0-9a-f]{4})h\)$", ins)
        if g and int(g.group(1), 16) in V.FICHAS:
            base = (i, int(g.group(1), 16))
        g = re.match(r"^ld de,0?([0-9a-f]{4})h$", ins)
        g = re.match(r"^ld a,0([0-9a-f]{2})h$", ins)
        if g:
            var = dato = pregunta = None
            for k in (1, 2):
                h = re.match(r"^ld \(0([0-9a-f]{4})h\),a$", lin[i + k][1]) if i + k < len(lin) else None
                if h:
                    pon(a, V.VALORES.get(int(h.group(1), 16), {}).get(int(g.group(1), 16)))
                    break
            continue
        if ins == "ld a,(hl)" and dato:
            pon(a, "el dato de esa tabla")
        g = re.match(r"^(?:cp|sub|add a,|and|or|xor) ?\((hl)\)$|^add a,\(hl\)$|^cp \(hl\)$", ins)
        if g and dato:
            pon(a, "con el de la tabla: %s" % (dato[0].lower() + dato[1:])[:60])
        g = re.match(r"^cp 0([0-9a-f]{2})h$", ins)
        if g and var:
            t = (V.VALORES_DE if isinstance(var, tuple) else V.VALORES).get(var, {}).get(int(g.group(1), 16))
            if t:
                pon(a, t + "?")
                pregunta = t
            continue
        g = re.match(r"^and 0([0-9a-f]{2})h$", ins)
        if g and var:
            t = V.BITS.get(var, {}).get(int(g.group(1), 16))
            if t:
                pon(a, t)
                pregunta = None if "?" not in t else t.rstrip("?")
            var = (var, int(g.group(1), 16))
            continue
        g = re.match(r"^(bit|set|res) ([0-7]),([a-ehl])$", ins)
        if g:
            for mm, x, z, r, v in V.REGISTROS:
                if mm == m and x <= a < z and r == g.group(3):
                    t = V.BITS.get(v, {}).get(1 << int(g.group(2)))
                    if t:
                        pon(a, {"bit": "%s?", "set": "%s: si", "res": "%s: ya no"}[g.group(1)] % t)
                        pregunta = t if g.group(1) == "bit" else None
            continue
        if ins == "or a" and var:
            t = (V.VALORES_DE if isinstance(var, tuple) else V.VALORES).get(var, {}).get(0)
            if t:
                pon(a, t + "?")
                pregunta = t
            continue
        g = re.match(r"^(jp|jr|call|ret) (n?z)(,.*)?$", ins)
        if g and pregunta:
            es = "z" if re.match(r"^(cp|or)", lin[i - 1][1]) else "nz"
            pon(a, ("%s: si" if g.group(2) == es else "%s: no") % pregunta)
            continue
        if ver_etiqueta(ins) or re.match(r"^(ld a|xor a|pop af|in a|call|inc a|dec a|sub|add a|rlca|rrca|rra|rla|ex af)", ins):
            var = pregunta = None


def sueltos(m, lin, pon):
    """Constantes y saltos cuyo sentido se ve en las instrucciones de al lado."""
    ins = [x[1] for x in lin]
    n = len(lin)
    donde = {a: i for i, (a, _, _) in enumerate(lin)}
    veces = lambda k: "%d veces" % (k or 256)            # noqa: E731
    for i, (a, x, _c) in enumerate(lin):
        g = re.match(r"^ld b,0([0-9a-f]{2})h$", x)
        if g:
            for k in range(i + 1, min(i + 60, n)):
                h = re.match(r"^djnz (?:L_([0-9A-F]{4})|\$([+-]\d+)|(\w+))$", ins[k])
                if h:
                    pon(a, veces(int(g.group(1), 16)))
                    break
                if ins[k] in ("otir", "inir"):
                    pon(a, "%d bytes" % (int(g.group(1), 16) or 256))
                    break
                if re.match(r"^(ld b,|ret$|jp \w+$)", ins[k]):
                    break
        g = re.match(r"^ld bc,0([0-9a-f]{4})h$", x)
        if g:
            for k in range(i + 1, min(i + 8, n)):
                if ins[k] in ("ldir", "cpir"):
                    pon(a, "%d bytes" % int(g.group(1), 16))
                    break
        g = re.match(r"^ld \(0([0-9a-f]{4})h\),a$", x)
        if g:
            pon(a, V.MAPPER.get(int(g.group(1), 16)))
        g = re.match(r"^ld (d|e),0([0-9a-f]{2})h$", x)
        if g:
            for k in range(i + 1, min(i + 8, n - 1)):
                if ins[k] == "ld a,080h" and ins[k + 1] == "add a,d":
                    v = int(g.group(2), 16)
                    pon(a, "R#%d" % v if g.group(1) == "d" else "el valor: 0x%02X" % v)
                    break
                if re.match(r"^ld %s," % g.group(1), ins[k]):
                    break
        g = re.match(r"^inc d$", x)
        if g and any(ins[k] == "ld a,080h" for k in range(i + 1, min(i + 8, n))):
            pon(a, "el registro siguiente")
        g = re.match(r"^(jp|jr|djnz) (?:(\w+),)?(?:L_([0-9A-F]{4})|(\w+)|\$([+-]\d+))$", x)
        if g:
            dst = int(g.group(3), 16) if g.group(3) else a + int(g.group(5)) if g.group(5) else None
            if dst in MANO.get(m, {}) and dst in donde:
                pon(a, "a: " + MANO[m][dst].rstrip("?:. ")[:70])
            if dst is not None and dst < a and a - dst < 0x180:
                pon(a, "otra vuelta")
        if x in ("xor a", "ld a,000h"):
            for k in (1, 2):
                h = re.match(r"^ld \(0([0-9a-f]{4})h\),a$", ins[i + k]) if i + k < n else None
                if h:
                    pon(a, V.VALORES.get(int(h.group(1), 16), {}).get(0) or "a cero")
                    break
        g = re.match(r"^ld hl,0([0-9a-f]{4})h$", x)
        if g and int(g.group(1), 16) in V.VARIABLES:
            for k in range(i + 1, min(i + 4, n)):
                if ins[k] in ("inc (hl)", "dec (hl)"):
                    pon(lin[k][0], "uno mas" if ins[k][0] == "i" else "uno menos")
                h = re.match(r"^(set|res|bit) ([0-7]),\(hl\)$", ins[k])
                if h:
                    t = V.BITS.get(int(g.group(1), 16), {}).get(1 << int(h.group(2)))
                    pon(lin[k][0], t and {"bit": "%s", "set": "%s: si", "res": "%s: ya no"}[h.group(1)] % t)
                if re.match(r"^(ld hl|inc hl|dec hl|add hl|pop hl|ex de)", ins[k]):
                    break
        if x == "di" and any(ins[k].startswith("out (c)") for k in range(i + 1, min(i + 4, n))):
            pon(a, "que la interrupcion no se cuele entre las dos escrituras")
        for op, que in (("add hl,hl", "por %d"), ("add a,a", "por %d"), ("rrca", "%d bits a la derecha"), ("rra", "%d bits a la derecha")):
            if x == op and (i == 0 or ins[i - 1] != op):
                k = i
                while k < n and ins[k] == op:
                    k += 1
                if k - i > 1:
                    pon(lin[k - 1][0], que % (1 << (k - i) if "por" in que else k - i))
        if i + 2 < n and x in ("ld e,(hl)", "ld c,(hl)") and ins[i + 1] == "inc hl" and ins[i + 2] in ("ld d,(hl)", "ld b,(hl)"):
            pon(lin[i + 2][0], "una palabra, a %s" % ("DE" if x[3] == "e" else "BC"))
        for op, que in (("push", "guarda los registros que va a usar"), ("pop", "y los deja como estaban")):
            if x.startswith(op) and (i == 0 or not ins[i - 1].startswith(op)) and i + 2 < n and ins[i + 1].startswith(op) and ins[i + 2].startswith(op):
                pon(a, que)
        if i + 2 < n and x == "ld (hl),e" and ins[i + 1] == "inc hl" and ins[i + 2] == "ld (hl),d":
            pon(lin[i + 2][0], "y guardada la palabra")
        for mm, d, z, campos_ in V.CAMPOS_SUMA:
            g = re.match(r"^ld (hl|bc),0([0-9a-f]{4})h$", x)
            if mm == m and d <= a < z and g and any(re.match(r"^add hl,(bc|de)$", q) for q in ins[i + 1:i + 3]):
                pon(a, campos_.get(int(g.group(2), 16)))


def ver_etiqueta(_ins):
    return False


def parametros(lin, i, pares, pon):
    for reg, fmt in pares:
        for k in range(i - 1, max(-1, i - 9), -1):
            a2, ins2, _ = lin[k]
            if re.match(r"^(jp|jr|ret|djnz|call)\b(?! n?[zc],)", ins2):
                break
            g = RE_LDP.match(ins2)
            if g and g.group(1) == reg:
                v = int(g.group(2), 16)
                n = fmt.count("%")
                pon(a2, fmt % (v >> 8, v & 0xFF) if n == 2 else (fmt % v if n else fmt))
                break
            if re.match(r"^(ld|pop|inc|dec) \(?%s\b(?!\))" % reg, ins2):
                break


def main(argv):
    dat = D.directivas()
    DAT.update(dat)
    for m in C.ORDEN:
        MANO[m] = {int(ln.split()[1], 0): ln.split(None, 2)[2] for ln in M.lee(m) if ln.startswith("C ") and len(ln.split()) > 2}
    nom = nombres()
    tx = textos()
    total = 0
    for m in C.ORDEN:
        out = propuestas(m, nom, tx) if os.path.exists(ver.ruta(m)) else {}
        total += len(out)
        print("%s: %d comentarios automaticos" % (m, len(out)))
        if "--escribe" in argv:
            with open(os.path.join(RAIZ, "src", m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(M.lee(m) + ["# --- DATOS (tools/datos.py) ---"] + dat[m] + [INI]
                                  + ["C %#06x %s" % (a, t) for a, t in sorted(out.items())]) + "\n")
    print("total %d" % total)


if __name__ == "__main__":
    main(sys.argv)
